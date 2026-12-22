;;; ==========================================
;;; SZABLONY FAKTÓW

(deftemplate pytanie
    (slot klucz (type SYMBOL))
    (slot typ (type SYMBOL))
    (multislot opcje (type SYMBOL))
)

(deftemplate wynik
    (slot klucz (type SYMBOL))
)

(deftemplate odpowiedz
    (slot pytanie (type SYMBOL))
    (slot wartosc (type SYMBOL))
)

;;; ==========================================
;;; PYTANIE STARTOWE

(defrule start-who-is-drinking
    (not (odpowiedz (pytanie who_is_drinking)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz who_is_drinking)
                     (typ jednokrotny)
                     (opcje someone_else personal_use)))
)

;;; ==========================================
;;; GAŁĄŹ 1: SOMEONE ELSE

(defrule ask-social-gathering
    (odpowiedz (pytanie who_is_drinking) (wartosc someone_else))
    (not (odpowiedz (pytanie social_gathering)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz social_gathering)
                     (typ jednokrotny)
                     (opcje yes no)))
)

;;; --- Social Gathering -> YES (PICK ONE) ---

(defrule ask-social-event
    (odpowiedz (pytanie who_is_drinking) (wartosc someone_else))
    (odpowiedz (pytanie social_gathering) (wartosc yes))
    (not (odpowiedz (pytanie social_event)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz social_event)
                     (typ jednokrotny)
                     (opcje dinner_party get_together bachelor_party art_opening beach_bbq)))
)

(defrule ask-dinner-party-who-is-cooking
    (odpowiedz (pytanie who_is_drinking) (wartosc someone_else))
    (odpowiedz (pytanie social_gathering) (wartosc yes))
    (odpowiedz (pytanie social_event) (wartosc dinner_party))
    (not (odpowiedz (pytanie who_is_cooking)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz who_is_cooking)
                     (typ jednokrotny)
                     (opcje them me)))
)

(defrule res-who-is-cooking-them
    (odpowiedz (pytanie who_is_drinking) (wartosc someone_else))
    (odpowiedz (pytanie social_gathering) (wartosc yes))
    (odpowiedz (pytanie social_event) (wartosc dinner_party))
    (odpowiedz (pytanie who_is_cooking) (wartosc them))
    (not (wynik))
    =>
    (assert (wynik (klucz red_blend)))
)

(defrule res-who-is-cooking-me
    (odpowiedz (pytanie who_is_drinking) (wartosc someone_else))
    (odpowiedz (pytanie social_gathering) (wartosc yes))
    (odpowiedz (pytanie social_event) (wartosc dinner_party))
    (odpowiedz (pytanie who_is_cooking) (wartosc me))
    (not (wynik))
    =>
    (assert (wynik (klucz dont_deserve_wine)))
)

(defrule res-bachelor-party
    (odpowiedz (pytanie who_is_drinking) (wartosc someone_else))
    (odpowiedz (pytanie social_gathering) (wartosc yes))
    (odpowiedz (pytanie social_event) (wartosc bachelor_party))
    (not (wynik))
    =>
    (assert (wynik (klucz bring_whisky_or_vodka)))
)

(defrule res-art-opening
    (odpowiedz (pytanie who_is_drinking) (wartosc someone_else))
    (odpowiedz (pytanie social_gathering) (wartosc yes))
    (odpowiedz (pytanie social_event) (wartosc art_opening))
    (not (wynik))
    =>
    (assert (wynik (klucz two_buck_chuck)))
)

(defrule res-beach-bbq
    (odpowiedz (pytanie who_is_drinking) (wartosc someone_else))
    (odpowiedz (pytanie social_gathering) (wartosc yes))
    (odpowiedz (pytanie social_event) (wartosc beach_bbq))
    (not (wynik))
    =>
    (assert (wynik (klucz beach_bbq_confiscated)))
)

(defrule ask-do-you-know-them
    (odpowiedz (pytanie who_is_drinking) (wartosc someone_else))
    (odpowiedz (pytanie social_gathering) (wartosc yes))
    (odpowiedz (pytanie social_event) (wartosc get_together))
    (not (odpowiedz (pytanie do_you_know_them)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz do_you_know_them)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-do-you-know-them-no
    (odpowiedz (pytanie who_is_drinking) (wartosc someone_else))
    (odpowiedz (pytanie social_gathering) (wartosc yes))
    (odpowiedz (pytanie social_event) (wartosc get_together))
    (odpowiedz (pytanie do_you_know_them) (wartosc no))
    (not (wynik))
    =>
    (assert (wynik (klucz bring_boring_bottle)))
)

(defrule ask-are-they-wine-lovers-social
    (odpowiedz (pytanie who_is_drinking) (wartosc someone_else))
    (odpowiedz (pytanie social_gathering) (wartosc yes))
    (odpowiedz (pytanie social_event) (wartosc get_together))
    (odpowiedz (pytanie do_you_know_them) (wartosc yes))
    (not (odpowiedz (pytanie are_they_wine_lovers)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz are_they_wine_lovers)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-wine-lovers-social-no
    (odpowiedz (pytanie who_is_drinking) (wartosc someone_else))
    (odpowiedz (pytanie social_gathering) (wartosc yes))
    (odpowiedz (pytanie social_event) (wartosc get_together))
    (odpowiedz (pytanie do_you_know_them) (wartosc yes))
    (odpowiedz (pytanie are_they_wine_lovers) (wartosc no))
    (not (wynik))
    =>
    (assert (wynik (klucz dont_deserve_wine)))
)

;;; --- Social Gathering -> NO (GIFT) ---

(defrule ask-are-they-wine-lovers-gift
    (odpowiedz (pytanie who_is_drinking) (wartosc someone_else))
    (odpowiedz (pytanie social_gathering) (wartosc no))
    (not (odpowiedz (pytanie are_they_wine_lovers)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz are_they_wine_lovers)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-wine-lovers-gift-no
    (odpowiedz (pytanie who_is_drinking) (wartosc someone_else))
    (odpowiedz (pytanie social_gathering) (wartosc no))
    (odpowiedz (pytanie are_they_wine_lovers) (wartosc no))
    (not (wynik))
    =>
    (assert (wynik (klucz dont_deserve_wine)))
)

(defrule ask-do-you-really-know-them
    (odpowiedz (pytanie who_is_drinking) (wartosc someone_else))
    (odpowiedz (pytanie social_gathering) (wartosc no))
    (odpowiedz (pytanie are_they_wine_lovers) (wartosc yes))
    (not (odpowiedz (pytanie do_you_really_know_them)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz do_you_really_know_them)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-really-know-them-no
    (odpowiedz (pytanie who_is_drinking) (wartosc someone_else))
    (odpowiedz (pytanie social_gathering) (wartosc no))
    (odpowiedz (pytanie are_they_wine_lovers) (wartosc yes))
    (odpowiedz (pytanie do_you_really_know_them) (wartosc no))
    (not (wynik))
    =>
    (assert (wynik (klucz dont_deserve_wine)))
)

;;; --- Wspólny węzeł: FAVORITE PEOPLE (GET TOGETHER + GIFT) ---

(defrule ask-favorite-people
    (or
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc someone_else))
            (odpowiedz (pytanie social_gathering) (wartosc yes))
            (odpowiedz (pytanie social_event) (wartosc get_together))
            (odpowiedz (pytanie do_you_know_them) (wartosc yes))
            (odpowiedz (pytanie are_they_wine_lovers) (wartosc yes))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc someone_else))
            (odpowiedz (pytanie social_gathering) (wartosc no))
            (odpowiedz (pytanie are_they_wine_lovers) (wartosc yes))
            (odpowiedz (pytanie do_you_really_know_them) (wartosc yes))
        )
    )
    (not (odpowiedz (pytanie favorite_people)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz favorite_people)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-favorite-people-yes
    (or
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc someone_else))
            (odpowiedz (pytanie social_gathering) (wartosc yes))
            (odpowiedz (pytanie social_event) (wartosc get_together))
            (odpowiedz (pytanie do_you_know_them) (wartosc yes))
            (odpowiedz (pytanie are_they_wine_lovers) (wartosc yes))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc someone_else))
            (odpowiedz (pytanie social_gathering) (wartosc no))
            (odpowiedz (pytanie are_they_wine_lovers) (wartosc yes))
            (odpowiedz (pytanie do_you_really_know_them) (wartosc yes))
        )
    )
    (odpowiedz (pytanie favorite_people) (wartosc yes))
    (not (wynik))
    =>
    (assert (wynik (klucz california_pinot_noir)))
)

(defrule res-favorite-people-no
    (or
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc someone_else))
            (odpowiedz (pytanie social_gathering) (wartosc yes))
            (odpowiedz (pytanie social_event) (wartosc get_together))
            (odpowiedz (pytanie do_you_know_them) (wartosc yes))
            (odpowiedz (pytanie are_they_wine_lovers) (wartosc yes))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc someone_else))
            (odpowiedz (pytanie social_gathering) (wartosc no))
            (odpowiedz (pytanie are_they_wine_lovers) (wartosc yes))
            (odpowiedz (pytanie do_you_really_know_them) (wartosc yes))
        )
    )
    (odpowiedz (pytanie favorite_people) (wartosc no))
    (not (wynik))
    =>
    (assert (wynik (klucz dont_deserve_wine)))
)

;;; ==========================================
;;; GAŁĄŹ 2: PERSONAL USE

(defrule ask-at-home
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (not (odpowiedz (pytanie at_home)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz at_home)
                     (typ jednokrotny)
                     (opcje yes no)))
)

;;; --- At Home -> YES ---

(defrule ask-alone-at-home
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc yes))
    (not (odpowiedz (pytanie alone)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz alone)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule ask-recovering-from-work
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc yes))
    (odpowiedz (pytanie alone) (wartosc yes))
    (not (odpowiedz (pytanie recovering_from_work)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz recovering_from_work)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-recovering-from-work-yes
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc yes))
    (odpowiedz (pytanie alone) (wartosc yes))
    (odpowiedz (pytanie recovering_from_work) (wartosc yes))
    (not (wynik))
    =>
    (assert (wynik (klucz sniff_pinot_noir)))
)

(defrule ask-getting-drunk
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc yes))
    (odpowiedz (pytanie alone) (wartosc yes))
    (odpowiedz (pytanie recovering_from_work) (wartosc no))
    (not (odpowiedz (pytanie getting_drunk)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz getting_drunk)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-getting-drunk-yes
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc yes))
    (odpowiedz (pytanie alone) (wartosc yes))
    (odpowiedz (pytanie recovering_from_work) (wartosc no))
    (odpowiedz (pytanie getting_drunk) (wartosc yes))
    (not (wynik))
    =>
    (assert (wynik (klucz zinfandel_or_shiraz)))
)

(defrule ask-feeling-fancy
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc yes))
    (odpowiedz (pytanie alone) (wartosc yes))
    (odpowiedz (pytanie recovering_from_work) (wartosc no))
    (odpowiedz (pytanie getting_drunk) (wartosc no))
    (not (odpowiedz (pytanie feeling_fancy)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz feeling_fancy)
                     (typ jednokrotny)
                     (opcje oui no)))
)

(defrule res-feeling-fancy-oui
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc yes))
    (odpowiedz (pytanie alone) (wartosc yes))
    (odpowiedz (pytanie recovering_from_work) (wartosc no))
    (odpowiedz (pytanie getting_drunk) (wartosc no))
    (odpowiedz (pytanie feeling_fancy) (wartosc oui))
    (not (wynik))
    =>
    (assert (wynik (klucz sangiovese_or_grenache)))
)

(defrule ask-daily-drinking-wine
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc yes))
    (odpowiedz (pytanie alone) (wartosc yes))
    (odpowiedz (pytanie recovering_from_work) (wartosc no))
    (odpowiedz (pytanie getting_drunk) (wartosc no))
    (odpowiedz (pytanie feeling_fancy) (wartosc no))
    (not (odpowiedz (pytanie daily_drinking_wine)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz daily_drinking_wine)
                     (typ jednokrotny)
                     (opcje yes no)))
)

;;; --- At Home -> NO (ON THE GO) ---

(defrule ask-on-the-go-type
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc no))
    (not (odpowiedz (pytanie on_the_go_type)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz on_the_go_type)
                     (typ jednokrotny)
                     (opcje special_occasions camping drinking_in_public restaurant dinner)))
)

(defrule res-camping
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc no))
    (odpowiedz (pytanie on_the_go_type) (wartosc camping))
    (not (wynik))
    =>
    (assert (wynik (klucz single_serve_box_wine)))
)

(defrule res-drinking-in-public
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc no))
    (odpowiedz (pytanie on_the_go_type) (wartosc drinking_in_public))
    (not (wynik))
    =>
    (assert (wynik (klucz single_serve_box_wine)))
)

;;; --- Special Occasions ---

(defrule ask-special-occasion-type
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc no))
    (odpowiedz (pytanie on_the_go_type) (wartosc special_occasions))
    (not (odpowiedz (pytanie special_occasion_type)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz special_occasion_type)
                     (typ jednokrotny)
                     (opcje anniversary eloping birthday blind_date new_years)))
)

(defrule ask-anniversary-number
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc no))
    (odpowiedz (pytanie on_the_go_type) (wartosc special_occasions))
    (odpowiedz (pytanie special_occasion_type) (wartosc anniversary))
    (not (odpowiedz (pytanie anniversary_number)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz anniversary_number)
                     (typ jednokrotny)
                     (opcje first second_plus)))
)

(defrule res-anniversary-first
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc no))
    (odpowiedz (pytanie on_the_go_type) (wartosc special_occasions))
    (odpowiedz (pytanie special_occasion_type) (wartosc anniversary))
    (odpowiedz (pytanie anniversary_number) (wartosc first))
    (not (wynik))
    =>
    (assert (wynik (klucz california_pinot_noir)))
)

(defrule res-anniversary-second-plus
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc no))
    (odpowiedz (pytanie on_the_go_type) (wartosc special_occasions))
    (odpowiedz (pytanie special_occasion_type) (wartosc anniversary))
    (odpowiedz (pytanie anniversary_number) (wartosc second_plus))
    (not (wynik))
    =>
    (assert (wynik (klucz merlot)))
)

(defrule res-eloping
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc no))
    (odpowiedz (pytanie on_the_go_type) (wartosc special_occasions))
    (odpowiedz (pytanie special_occasion_type) (wartosc eloping))
    (not (wynik))
    =>
    (assert (wynik (klucz riesling_or_chenin_blanc)))
)

(defrule ask-birthday-old
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc no))
    (odpowiedz (pytanie on_the_go_type) (wartosc special_occasions))
    (odpowiedz (pytanie special_occasion_type) (wartosc birthday))
    (not (odpowiedz (pytanie birthday_old)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz birthday_old)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-birthday-old-yes
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc no))
    (odpowiedz (pytanie on_the_go_type) (wartosc special_occasions))
    (odpowiedz (pytanie special_occasion_type) (wartosc birthday))
    (odpowiedz (pytanie birthday_old) (wartosc yes))
    (not (wynik))
    =>
    (assert (wynik (klucz california_pinot_noir)))
)

(defrule res-birthday-old-no
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc no))
    (odpowiedz (pytanie on_the_go_type) (wartosc special_occasions))
    (odpowiedz (pytanie special_occasion_type) (wartosc birthday))
    (odpowiedz (pytanie birthday_old) (wartosc no))
    (not (wynik))
    =>
    (assert (wynik (klucz riesling_or_chenin_blanc)))
)

(defrule res-blind-date
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc no))
    (odpowiedz (pytanie on_the_go_type) (wartosc special_occasions))
    (odpowiedz (pytanie special_occasion_type) (wartosc blind_date))
    (not (wynik))
    =>
    (assert (wynik (klucz riesling_or_chenin_blanc)))
)

(defrule ask-alone-new-years
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc no))
    (odpowiedz (pytanie on_the_go_type) (wartosc special_occasions))
    (odpowiedz (pytanie special_occasion_type) (wartosc new_years))
    (not (odpowiedz (pytanie alone)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz alone)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-new-years-alone-yes
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc no))
    (odpowiedz (pytanie on_the_go_type) (wartosc special_occasions))
    (odpowiedz (pytanie special_occasion_type) (wartosc new_years))
    (odpowiedz (pytanie alone) (wartosc yes))
    (not (wynik))
    =>
    (assert (wynik (klucz sangiovese_or_grenache)))
)

(defrule res-new-years-alone-no
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc no))
    (odpowiedz (pytanie on_the_go_type) (wartosc special_occasions))
    (odpowiedz (pytanie special_occasion_type) (wartosc new_years))
    (odpowiedz (pytanie alone) (wartosc no))
    (not (wynik))
    =>
    (assert (wynik (klucz spanish_cava)))
)

;;; --- Restaurant ---

(defrule ask-restaurant-fancy
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc no))
    (odpowiedz (pytanie on_the_go_type) (wartosc restaurant))
    (not (odpowiedz (pytanie restaurant_fancy)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz restaurant_fancy)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule ask-order-from-window
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc no))
    (odpowiedz (pytanie on_the_go_type) (wartosc restaurant))
    (odpowiedz (pytanie restaurant_fancy) (wartosc no))
    (not (odpowiedz (pytanie order_from_window)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz order_from_window)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-order-from-window-yes
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc no))
    (odpowiedz (pytanie on_the_go_type) (wartosc restaurant))
    (odpowiedz (pytanie restaurant_fancy) (wartosc no))
    (odpowiedz (pytanie order_from_window) (wartosc yes))
    (not (wynik))
    =>
    (assert (wynik (klucz three_liter_box_wine)))
)

(defrule res-order-from-window-no
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc no))
    (odpowiedz (pytanie on_the_go_type) (wartosc restaurant))
    (odpowiedz (pytanie restaurant_fancy) (wartosc no))
    (odpowiedz (pytanie order_from_window) (wartosc no))
    (not (wynik))
    =>
    (assert (wynik (klucz california_cabernet)))
)

(defrule ask-pronounce-menu
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc no))
    (odpowiedz (pytanie on_the_go_type) (wartosc restaurant))
    (odpowiedz (pytanie restaurant_fancy) (wartosc yes))
    (not (odpowiedz (pytanie pronounce_menu)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz pronounce_menu)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-pronounce-menu-no
    (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
    (odpowiedz (pytanie at_home) (wartosc no))
    (odpowiedz (pytanie on_the_go_type) (wartosc restaurant))
    (odpowiedz (pytanie restaurant_fancy) (wartosc yes))
    (odpowiedz (pytanie pronounce_menu) (wartosc no))
    (not (wynik))
    =>
    (assert (wynik (klucz cotes_du_rhone)))
)

;;; ==========================================
;;; WSPÓLNY WĘZEŁ: DINNER (AT HOME ALONE->NO + ON THE GO->DINNER)

(defrule ask-wine-main-course
    (or
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc no))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc no))
            (odpowiedz (pytanie on_the_go_type) (wartosc dinner))
        )
    )
    (not (odpowiedz (pytanie wine_main_course)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz wine_main_course)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-wine-main-course-yes
    (or
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc no))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc no))
            (odpowiedz (pytanie on_the_go_type) (wartosc dinner))
        )
    )
    (odpowiedz (pytanie wine_main_course) (wartosc yes))
    (not (wynik))
    =>
    (assert (wynik (klucz sangiovese_or_grenache)))
)

(defrule ask-dinner-microwave
    (or
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc no))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc no))
            (odpowiedz (pytanie on_the_go_type) (wartosc dinner))
        )
    )
    (odpowiedz (pytanie wine_main_course) (wartosc no))
    (not (odpowiedz (pytanie dinner_microwave)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz dinner_microwave)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-dinner-microwave-yes
    (or
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc no))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc no))
            (odpowiedz (pytanie on_the_go_type) (wartosc dinner))
        )
    )
    (odpowiedz (pytanie wine_main_course) (wartosc no))
    (odpowiedz (pytanie dinner_microwave) (wartosc yes))
    (not (wynik))
    =>
    (assert (wynik (klucz three_liter_box_wine)))
)

(defrule ask-cooking-with-wine
    (or
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc no))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc no))
            (odpowiedz (pytanie on_the_go_type) (wartosc dinner))
        )
    )
    (odpowiedz (pytanie wine_main_course) (wartosc no))
    (odpowiedz (pytanie dinner_microwave) (wartosc no))
    (not (odpowiedz (pytanie cooking_with_wine)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz cooking_with_wine)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-cooking-with-wine-yes
    (or
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc no))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc no))
            (odpowiedz (pytanie on_the_go_type) (wartosc dinner))
        )
    )
    (odpowiedz (pytanie wine_main_course) (wartosc no))
    (odpowiedz (pytanie dinner_microwave) (wartosc no))
    (odpowiedz (pytanie cooking_with_wine) (wartosc yes))
    (not (wynik))
    =>
    (assert (wynik (klucz sauvignon_blanc)))
)

;;; ==========================================
;;; WSPÓLNY WĘZEŁ: KOOL-AID MAN (DAILY DRINKING + DINNER COOKING->NO)

(defrule ask-kool-aid-man
    (or
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc yes))
            (odpowiedz (pytanie recovering_from_work) (wartosc no))
            (odpowiedz (pytanie getting_drunk) (wartosc no))
            (odpowiedz (pytanie feeling_fancy) (wartosc no))
            (odpowiedz (pytanie daily_drinking_wine) (wartosc yes))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc no))
            (odpowiedz (pytanie wine_main_course) (wartosc no))
            (odpowiedz (pytanie dinner_microwave) (wartosc no))
            (odpowiedz (pytanie cooking_with_wine) (wartosc no))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc no))
            (odpowiedz (pytanie on_the_go_type) (wartosc dinner))
            (odpowiedz (pytanie wine_main_course) (wartosc no))
            (odpowiedz (pytanie dinner_microwave) (wartosc no))
            (odpowiedz (pytanie cooking_with_wine) (wartosc no))
        )
    )
    (not (odpowiedz (pytanie kool_aid_man)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz kool_aid_man)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-kool-aid-yes
    (or
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc yes))
            (odpowiedz (pytanie recovering_from_work) (wartosc no))
            (odpowiedz (pytanie getting_drunk) (wartosc no))
            (odpowiedz (pytanie feeling_fancy) (wartosc no))
            (odpowiedz (pytanie daily_drinking_wine) (wartosc yes))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc no))
            (odpowiedz (pytanie wine_main_course) (wartosc no))
            (odpowiedz (pytanie dinner_microwave) (wartosc no))
            (odpowiedz (pytanie cooking_with_wine) (wartosc no))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc no))
            (odpowiedz (pytanie on_the_go_type) (wartosc dinner))
            (odpowiedz (pytanie wine_main_course) (wartosc no))
            (odpowiedz (pytanie dinner_microwave) (wartosc no))
            (odpowiedz (pytanie cooking_with_wine) (wartosc no))
        )
    )
    (odpowiedz (pytanie kool_aid_man) (wartosc yes))
    (not (wynik))
    =>
    (assert (wynik (klucz argentinian_malbec)))
)

(defrule ask-eat-dirt
    (or
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc yes))
            (odpowiedz (pytanie recovering_from_work) (wartosc no))
            (odpowiedz (pytanie getting_drunk) (wartosc no))
            (odpowiedz (pytanie feeling_fancy) (wartosc no))
            (odpowiedz (pytanie daily_drinking_wine) (wartosc yes))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc no))
            (odpowiedz (pytanie wine_main_course) (wartosc no))
            (odpowiedz (pytanie dinner_microwave) (wartosc no))
            (odpowiedz (pytanie cooking_with_wine) (wartosc no))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc no))
            (odpowiedz (pytanie on_the_go_type) (wartosc dinner))
            (odpowiedz (pytanie wine_main_course) (wartosc no))
            (odpowiedz (pytanie dinner_microwave) (wartosc no))
            (odpowiedz (pytanie cooking_with_wine) (wartosc no))
        )
    )
    (odpowiedz (pytanie kool_aid_man) (wartosc no))
    (not (odpowiedz (pytanie eat_dirt)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz eat_dirt)
                     (typ jednokrotny)
                     (opcje yum no)))
)

(defrule res-eat-dirt-yum
    (or
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc yes))
            (odpowiedz (pytanie recovering_from_work) (wartosc no))
            (odpowiedz (pytanie getting_drunk) (wartosc no))
            (odpowiedz (pytanie feeling_fancy) (wartosc no))
            (odpowiedz (pytanie daily_drinking_wine) (wartosc yes))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc no))
            (odpowiedz (pytanie wine_main_course) (wartosc no))
            (odpowiedz (pytanie dinner_microwave) (wartosc no))
            (odpowiedz (pytanie cooking_with_wine) (wartosc no))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc no))
            (odpowiedz (pytanie on_the_go_type) (wartosc dinner))
            (odpowiedz (pytanie wine_main_course) (wartosc no))
            (odpowiedz (pytanie dinner_microwave) (wartosc no))
            (odpowiedz (pytanie cooking_with_wine) (wartosc no))
        )
    )
    (odpowiedz (pytanie kool_aid_man) (wartosc no))
    (odpowiedz (pytanie eat_dirt) (wartosc yum))
    (not (wynik))
    =>
    (assert (wynik (klucz chinon_or_bourgueil)))
)

(defrule ask-spray-butter
    (or
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc yes))
            (odpowiedz (pytanie recovering_from_work) (wartosc no))
            (odpowiedz (pytanie getting_drunk) (wartosc no))
            (odpowiedz (pytanie feeling_fancy) (wartosc no))
            (odpowiedz (pytanie daily_drinking_wine) (wartosc yes))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc no))
            (odpowiedz (pytanie wine_main_course) (wartosc no))
            (odpowiedz (pytanie dinner_microwave) (wartosc no))
            (odpowiedz (pytanie cooking_with_wine) (wartosc no))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc no))
            (odpowiedz (pytanie on_the_go_type) (wartosc dinner))
            (odpowiedz (pytanie wine_main_course) (wartosc no))
            (odpowiedz (pytanie dinner_microwave) (wartosc no))
            (odpowiedz (pytanie cooking_with_wine) (wartosc no))
        )
    )
    (odpowiedz (pytanie kool_aid_man) (wartosc no))
    (odpowiedz (pytanie eat_dirt) (wartosc no))
    (not (odpowiedz (pytanie spray_butter)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz spray_butter)
                     (typ jednokrotny)
                     (opcje yep no_excl)))
)

(defrule res-spray-butter-yep
    (or
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc yes))
            (odpowiedz (pytanie recovering_from_work) (wartosc no))
            (odpowiedz (pytanie getting_drunk) (wartosc no))
            (odpowiedz (pytanie feeling_fancy) (wartosc no))
            (odpowiedz (pytanie daily_drinking_wine) (wartosc yes))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc no))
            (odpowiedz (pytanie wine_main_course) (wartosc no))
            (odpowiedz (pytanie dinner_microwave) (wartosc no))
            (odpowiedz (pytanie cooking_with_wine) (wartosc no))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc no))
            (odpowiedz (pytanie on_the_go_type) (wartosc dinner))
            (odpowiedz (pytanie wine_main_course) (wartosc no))
            (odpowiedz (pytanie dinner_microwave) (wartosc no))
            (odpowiedz (pytanie cooking_with_wine) (wartosc no))
        )
    )
    (odpowiedz (pytanie kool_aid_man) (wartosc no))
    (odpowiedz (pytanie eat_dirt) (wartosc no))
    (odpowiedz (pytanie spray_butter) (wartosc yep))
    (not (wynik))
    =>
    (assert (wynik (klucz buttery_chardonnay)))
)

(defrule res-spray-butter-no
    (or
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc yes))
            (odpowiedz (pytanie recovering_from_work) (wartosc no))
            (odpowiedz (pytanie getting_drunk) (wartosc no))
            (odpowiedz (pytanie feeling_fancy) (wartosc no))
            (odpowiedz (pytanie daily_drinking_wine) (wartosc yes))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc no))
            (odpowiedz (pytanie wine_main_course) (wartosc no))
            (odpowiedz (pytanie dinner_microwave) (wartosc no))
            (odpowiedz (pytanie cooking_with_wine) (wartosc no))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc no))
            (odpowiedz (pytanie on_the_go_type) (wartosc dinner))
            (odpowiedz (pytanie wine_main_course) (wartosc no))
            (odpowiedz (pytanie dinner_microwave) (wartosc no))
            (odpowiedz (pytanie cooking_with_wine) (wartosc no))
        )
    )
    (odpowiedz (pytanie kool_aid_man) (wartosc no))
    (odpowiedz (pytanie eat_dirt) (wartosc no))
    (odpowiedz (pytanie spray_butter) (wartosc no_excl))
    (not (wynik))
    =>
    (assert (wynik (klucz thnx_for_playing)))
)

;;; ==========================================
;;; WSPÓLNY WĘZEŁ: NEW VS. OLD WORLD (WINE COLLECTION + PRONOUNCE MENU->YES)

(defrule ask-new-vs-old
    (or
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc yes))
            (odpowiedz (pytanie recovering_from_work) (wartosc no))
            (odpowiedz (pytanie getting_drunk) (wartosc no))
            (odpowiedz (pytanie feeling_fancy) (wartosc no))
            (odpowiedz (pytanie daily_drinking_wine) (wartosc no))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc no))
            (odpowiedz (pytanie on_the_go_type) (wartosc restaurant))
            (odpowiedz (pytanie restaurant_fancy) (wartosc yes))
            (odpowiedz (pytanie pronounce_menu) (wartosc yes))
        )
    )
    (not (odpowiedz (pytanie new_vs_old)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz new_vs_old)
                     (typ jednokrotny)
                     (opcje old new what)))
)

(defrule res-new-vs-old-what
    (or
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc yes))
            (odpowiedz (pytanie recovering_from_work) (wartosc no))
            (odpowiedz (pytanie getting_drunk) (wartosc no))
            (odpowiedz (pytanie feeling_fancy) (wartosc no))
            (odpowiedz (pytanie daily_drinking_wine) (wartosc no))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc no))
            (odpowiedz (pytanie on_the_go_type) (wartosc restaurant))
            (odpowiedz (pytanie restaurant_fancy) (wartosc yes))
            (odpowiedz (pytanie pronounce_menu) (wartosc yes))
        )
    )
    (odpowiedz (pytanie new_vs_old) (wartosc what))
    (not (wynik))
    =>
    (assert (wynik (klucz thnx_for_playing)))
)

(defrule res-new-vs-old-old
    (or
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc yes))
            (odpowiedz (pytanie recovering_from_work) (wartosc no))
            (odpowiedz (pytanie getting_drunk) (wartosc no))
            (odpowiedz (pytanie feeling_fancy) (wartosc no))
            (odpowiedz (pytanie daily_drinking_wine) (wartosc no))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc no))
            (odpowiedz (pytanie on_the_go_type) (wartosc restaurant))
            (odpowiedz (pytanie restaurant_fancy) (wartosc yes))
            (odpowiedz (pytanie pronounce_menu) (wartosc yes))
        )
    )
    (odpowiedz (pytanie new_vs_old) (wartosc old))
    (not (wynik))
    =>
    (assert (wynik (klucz bordeaux_or_burgundy)))
)

(defrule ask-into-cults
    (or
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc yes))
            (odpowiedz (pytanie recovering_from_work) (wartosc no))
            (odpowiedz (pytanie getting_drunk) (wartosc no))
            (odpowiedz (pytanie feeling_fancy) (wartosc no))
            (odpowiedz (pytanie daily_drinking_wine) (wartosc no))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc no))
            (odpowiedz (pytanie on_the_go_type) (wartosc restaurant))
            (odpowiedz (pytanie restaurant_fancy) (wartosc yes))
            (odpowiedz (pytanie pronounce_menu) (wartosc yes))
        )
    )
    (odpowiedz (pytanie new_vs_old) (wartosc new))
    (not (odpowiedz (pytanie into_cults)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz into_cults)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-into-cults-yes
    (or
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc yes))
            (odpowiedz (pytanie recovering_from_work) (wartosc no))
            (odpowiedz (pytanie getting_drunk) (wartosc no))
            (odpowiedz (pytanie feeling_fancy) (wartosc no))
            (odpowiedz (pytanie daily_drinking_wine) (wartosc no))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc no))
            (odpowiedz (pytanie on_the_go_type) (wartosc restaurant))
            (odpowiedz (pytanie restaurant_fancy) (wartosc yes))
            (odpowiedz (pytanie pronounce_menu) (wartosc yes))
        )
    )
    (odpowiedz (pytanie new_vs_old) (wartosc new))
    (odpowiedz (pytanie into_cults) (wartosc yes))
    (not (wynik))
    =>
    (assert (wynik (klucz sine_qua_non_or_cayuse)))
)

(defrule res-into-cults-no
    (or
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc yes))
            (odpowiedz (pytanie alone) (wartosc yes))
            (odpowiedz (pytanie recovering_from_work) (wartosc no))
            (odpowiedz (pytanie getting_drunk) (wartosc no))
            (odpowiedz (pytanie feeling_fancy) (wartosc no))
            (odpowiedz (pytanie daily_drinking_wine) (wartosc no))
        )
        (and
            (odpowiedz (pytanie who_is_drinking) (wartosc personal_use))
            (odpowiedz (pytanie at_home) (wartosc no))
            (odpowiedz (pytanie on_the_go_type) (wartosc restaurant))
            (odpowiedz (pytanie restaurant_fancy) (wartosc yes))
            (odpowiedz (pytanie pronounce_menu) (wartosc yes))
        )
    )
    (odpowiedz (pytanie new_vs_old) (wartosc new))
    (odpowiedz (pytanie into_cults) (wartosc no))
    (not (wynik))
    =>
    (assert (wynik (klucz california_cabernet)))
)
