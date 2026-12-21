import json
import tkinter as tk
from tkinter import messagebox
import clips


class WineExpertApp:
    def __init__(self, root: tk.Tk):
        self.root = root
        self.root.title("How to Choose a Bottle of Wine")
        self.root.geometry("460x320")

        # Wczytanie tekstów z zewnętrznego pliku zasobowego (separacja warstw)
        with open("teksty.json", "r", encoding="utf-8") as f:
            self.teksty = json.load(f)

        # Inicjalizacja silnika CLIPS
        self.env = clips.Environment()
        self.env.load("baza_wiedzy.clp")
        self.env.reset()

        # Elementy GUI
        self.question_label = tk.Label(root, text="", font=("Arial", 13, "bold"), wraplength=420, pady=15)
        self.question_label.pack()

        self.options_frame = tk.Frame(root)
        self.options_frame.pack(pady=10)

        self.selected_option = tk.StringVar()
        self.current_question_key = None
        self.current_question_fact = None

        self.next_button = tk.Button(root, text="Dalej (Enter)", command=self.submit_answer, width=18)
        self.next_button.pack(pady=15)

        # Obsługa klawiatury
        self.root.bind("<Return>", lambda event: self.submit_answer())

        self.step()

    def clear_options(self):
        for widget in self.options_frame.winfo_children():
            widget.destroy()

    def step(self):
        self.env.run()
        self.clear_options()

        # Sprawdź, czy jest wynik końcowy (odpytywanie faktów)
        wyniki = [f for f in self.env.facts() if f.template.name == "wynik"]
        if wyniki:
            klucz = str(wyniki[0]["klucz"])
            opis = self.teksty["wyniki"].get(klucz, klucz)
            self.question_label.config(text="Rekomendacja:")
            tk.Label(self.options_frame, text=opis, font=("Arial", 11), wraplength=400).pack(pady=10)
            self.next_button.config(text="Zakończ (Enter)", command=self.root.destroy)
            return

        # Sprawdź, czy jest pytanie do zadania
        pytania = [f for f in self.env.facts() if f.template.name == "pytanie"]
        if pytania:
            self.current_question_fact = pytania[0]
            self.current_question_key = str(self.current_question_fact["klucz"])
            opcje = [str(o) for o in self.current_question_fact["opcje"]]

            tresc = self.teksty["pytania"].get(self.current_question_key, self.current_question_key)
            self.question_label.config(text=tresc)

            self.selected_option.set(opcje[0])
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
            messagebox.showinfo("Koniec", "Brak dalszych reguł dla tej ścieżki.")
            self.root.destroy()

    def submit_answer(self):
        if self.current_question_fact is None:
            return
        wybor = self.selected_option.get()
        if not wybor:
            return

        # Usuwamy bieżące pytanie i dodajemy odpowiedź użytkownika jako fakt przedmiotowy
        self.current_question_fact.retract()
        self.env.assert_string(f"(odpowiedz (pytanie {self.current_question_key}) (wartosc {wybor}))")
        self.current_question_fact = None
        self.step()


if __name__ == "__main__":
    root = tk.Tk()
    app = WineExpertApp(root)
    root.mainloop()