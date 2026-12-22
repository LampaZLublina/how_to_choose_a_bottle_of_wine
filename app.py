import json
import sys
from pathlib import Path
import tkinter as tk
from tkinter import messagebox
import clips


def get_base_dir() -> Path:
    if getattr(sys, "frozen", False):
        return Path(sys.executable).resolve().parent
    return Path(__file__).resolve().parent


class WineExpertApp:
    def __init__(self, root: tk.Tk):
        self.root = root
        base_dir = get_base_dir()

        with open(base_dir / "teksty.json", "r", encoding="utf-8") as f:
            self.teksty = json.load(f)
        self.ui = self.teksty["ui"]

        self.root.title(self.ui["title"])
        self.root.geometry("500x360")
        self.root.minsize(460, 320)

        self.env = clips.Environment()
        self.env.load(str(base_dir / "baza_wiedzy.clp"))
        self.env.reset()

        self.question_label = tk.Label(
            root, text="", font=("Arial", 13, "bold"), wraplength=440, pady=15
        )
        self.question_label.pack()

        self.options_frame = tk.Frame(root)
        self.options_frame.pack(pady=10)

        self.selected_option = tk.StringVar()
        self.selected_option.trace_add("write", self._update_next_button_state)
        self.multi_vars: dict[str, tk.BooleanVar] = {}
        self.current_question_key = None
        self.current_question_type = None
        self.current_question_fact = None
        self.finished = False

        self.next_button = tk.Button(
            root, text=self.ui["next_button"], command=self.on_action, width=18
        )
        self.next_button.pack(pady=15)

        self.root.bind("<Return>", lambda event: self.on_action())

        self.step()

    def _has_selection(self) -> bool:
        if self.current_question_type == "wielokrotny":
            return any(var.get() for var in self.multi_vars.values())
        return bool(self.selected_option.get())

    def _update_next_button_state(self, *_args):
        if self.finished:
            self.next_button.config(state="normal")
            return
        state = "normal" if self._has_selection() else "disabled"
        self.next_button.config(state=state)

    def clear_options(self):
        for widget in self.options_frame.winfo_children():
            widget.destroy()
        self.multi_vars.clear()

    def step(self):
        self.env.run()
        self.clear_options()

        wyniki = [f for f in self.env.facts() if f.template.name == "wynik"]
        if wyniki:
            self.finished = True
            self.current_question_fact = None
            self.current_question_key = None
            self.current_question_type = None
            klucz = str(wyniki[0]["klucz"])
            opis = self.teksty["wyniki"].get(klucz, klucz)
            self.question_label.config(text=self.ui["recommendation_header"])
            tk.Label(
                self.options_frame, text=opis, font=("Arial", 11), wraplength=420
            ).pack(pady=10)
            self.next_button.config(text=self.ui["finish_button"], state="normal")
            return

        pytania = [f for f in self.env.facts() if f.template.name == "pytanie"]
        if pytania:
            self.finished = False
            self.current_question_fact = pytania[0]
            self.current_question_key = str(self.current_question_fact["klucz"])
            self.current_question_type = str(self.current_question_fact["typ"])
            opcje = [str(o) for o in self.current_question_fact["opcje"]]

            tresc = self.teksty["pytania"].get(
                self.current_question_key, self.current_question_key
            )
            self.question_label.config(text=tresc)
            self.next_button.config(text=self.ui["next_button"], state="disabled")

            if self.current_question_type == "wielokrotny":
                for opcja in opcje:
                    etykieta = self.teksty["opcje"].get(opcja, opcja)
                    var = tk.BooleanVar(value=False)
                    var.trace_add("write", self._update_next_button_state)
                    self.multi_vars[opcja] = var
                    cb = tk.Checkbutton(
                        self.options_frame,
                        text=etykieta,
                        variable=var,
                        font=("Arial", 11),
                        anchor="w",
                    )
                    cb.pack(fill="x", padx=20, pady=2)
            else:
                self.selected_option.set("")
                for opcja in opcje:
                    etykieta = self.teksty["opcje"].get(opcja, opcja)
                    rb = tk.Radiobutton(
                        self.options_frame,
                        text=etykieta,
                        variable=self.selected_option,
                        value=opcja,
                        font=("Arial", 11),
                        anchor="w",
                    )
                    rb.pack(fill="x", padx=20, pady=2)
        else:
            messagebox.showinfo(
                self.ui["end_dialog_title"], self.ui["no_rules_message"]
            )
            self.root.destroy()

    def on_action(self):
        if self.finished:
            self.root.destroy()
            return
        self.submit_answer()

    def submit_answer(self):
        if self.current_question_fact is None or not self._has_selection():
            return

        if self.current_question_type == "wielokrotny":
            wybory = [opt for opt, var in self.multi_vars.items() if var.get()]
        else:
            wybory = [self.selected_option.get()]

        self.current_question_fact.retract()
        for wybor in wybory:
            self.env.assert_string(
                f"(odpowiedz (pytanie {self.current_question_key}) (wartosc {wybor}))"
            )

        self.current_question_fact = None
        self.step()


if __name__ == "__main__":
    root = tk.Tk()
    app = WineExpertApp(root)
    root.mainloop()
