;;; ==========================================
;;; SZABLONY KOMUNIKACYJNE I PRZEDMIOTOWE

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

;;; --- Social Gathering -> YES ---

(defrule ask-social-event
    (odpowiedz (pytanie social_gathering) (wartosc yes))
    (not (odpowiedz (pytanie social_event)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz social_event)
                     (typ jednokrotny)
                     (opcje dinner_party get_together bachelor_party art_opening beach_bbq)))
)

(defrule res-beach-bbq
    (odpowiedz (pytanie social_event) (wartosc beach_bbq))
    (not (wynik))
    =>
    (assert (wynik (klucz beach_bbq_confiscated)))
)

(defrule res-art-opening
    (odpowiedz (pytanie social_event) (wartosc art_opening))
    (not (wynik))
    =>
    (assert (wynik (klucz two_buck_chuck)))
)

(defrule res-dinner-party
    (odpowiedz (pytanie social_event) (wartosc dinner_party))
    (not (wynik))
    =>
    (assert (wynik (klucz red_blend)))
)

(defrule res-bachelor-party
    (odpowiedz (pytanie social_event) (wartosc bachelor_party))
    (not (wynik))
    =>
    (assert (wynik (klucz dont_deserve_wine)))
)

(defrule ask-get-together-who-is-cooking
    (odpowiedz (pytanie social_event) (wartosc get_together))
    (not (odpowiedz (pytanie who_is_cooking)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz who_is_cooking)
                     (typ jednokrotny)
                     (opcje them me)))
)

(defrule res-who-is-cooking-them
    (odpowiedz (pytanie who_is_cooking) (wartosc them))
    (not (wynik))
    =>
    (assert (wynik (klucz bring_whisky_or_vodka)))
)

(defrule ask-do-you-know-them
    (odpowiedz (pytanie who_is_cooking) (wartosc me))
    (not (odpowiedz (pytanie do_you_know_them)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz do_you_know_them)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-do-you-know-them-no
    (odpowiedz (pytanie do_you_know_them) (wartosc no))
    (not (wynik))
    =>
    (assert (wynik (klucz bring_boring_bottle)))
)

(defrule ask-are-they-wine-lovers-social
    (odpowiedz (pytanie do_you_know_them) (wartosc yes))
    (not (odpowiedz (pytanie are_they_wine_lovers)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz are_they_wine_lovers)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-wine-lovers-social-yes
    (odpowiedz (pytanie who_is_drinking) (wartosc someone_else))
    (odpowiedz (pytanie social_gathering) (wartosc yes))
    (odpowiedz (pytanie are_they_wine_lovers) (wartosc yes))
    (not (wynik))
    =>
    (assert (wynik (klucz bring_boring_bottle)))
)

(defrule res-wine-lovers-social-no
    (odpowiedz (pytanie who_is_drinking) (wartosc someone_else))
    (odpowiedz (pytanie social_gathering) (wartosc yes))
    (odpowiedz (pytanie are_they_wine_lovers) (wartosc no))
    (not (wynik))
    =>
    (assert (wynik (klucz sniff_pinot_noir)))
)

;;; --- Social Gathering -> NO (GIFT) ---

(defrule ask-gift-wine-lover
    (odpowiedz (pytanie social_gathering) (wartosc no))
    (not (odpowiedz (pytanie gift_wine_lover)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz gift_wine_lover)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-gift-wine-lover-no
    (odpowiedz (pytanie gift_wine_lover) (wartosc no))
    (not (wynik))
    =>
    (assert (wynik (klucz two_buck_chuck)))
)

(defrule ask-do-you-really-know-them
    (odpowiedz (pytanie gift_wine_lover) (wartosc yes))
    (not (odpowiedz (pytanie do_you_really_know_them)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz do_you_really_know_them)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-really-know-them-no
    (odpowiedz (pytanie do_you_really_know_them) (wartosc no))
    (not (wynik))
    =>
    (assert (wynik (klucz dont_deserve_wine)))
)

(defrule ask-favorite-people
    (odpowiedz (pytanie do_you_really_know_them) (wartosc yes))
    (not (odpowiedz (pytanie favorite_people)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz favorite_people)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-favorite-people-no
    (odpowiedz (pytanie favorite_people) (wartosc no))
    (not (wynik))
    =>
    (assert (wynik (klucz merlot)))
)

(defrule res-favorite-people-yes
    (odpowiedz (pytanie favorite_people) (wartosc yes))
    (not (wynik))
    =>
    (assert (wynik (klucz california_pinot_noir)))
)

;;; ==========================================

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

(defrule ask-alone
    (odpowiedz (pytanie at_home) (wartosc yes))
    (not (odpowiedz (pytanie alone)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz alone)
                     (typ jednokrotny)
                     (opcje yes no)))
)

;;; --- Alone -> YES ---

(defrule ask-recovering-from-work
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

(defrule res-recovering-from-work-no
    (odpowiedz (pytanie recovering_from_work) (wartosc no))
    (not (wynik))
    =>
    (assert (wynik (klucz sniff_pinot_noir)))
)

(defrule ask-getting-drunk
    (odpowiedz (pytanie recovering_from_work) (wartosc yes))
    (not (odpowiedz (pytanie getting_drunk)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz getting_drunk)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-getting-drunk-yes
    (odpowiedz (pytanie getting_drunk) (wartosc yes))
    (not (wynik))
    =>
    (assert (wynik (klucz zinfandel_or_shiraz)))
)

(defrule ask-feeling-fancy
    (odpowiedz (pytanie getting_drunk) (wartosc no))
    (not (odpowiedz (pytanie feeling_fancy)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz feeling_fancy)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-feeling-fancy-yes
    (odpowiedz (pytanie feeling_fancy) (wartosc yes))
    (not (wynik))
    =>
    (assert (wynik (klucz zinfandel_or_shiraz)))
)

(defrule res-feeling-fancy-no
    (odpowiedz (pytanie feeling_fancy) (wartosc no))
    (not (wynik))
    =>
    (assert (wynik (klucz sangiovese_or_grenache)))
)

;;; --- Alone -> NO (DINNER / DAILY) ---

(defrule ask-wine-main-course
    (odpowiedz (pytanie at_home) (wartosc yes))
    (odpowiedz (pytanie alone) (wartosc no))
    (not (odpowiedz (pytanie wine_main_course)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz wine_main_course)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-wine-main-course-yes
    (odpowiedz (pytanie wine_main_course) (wartosc yes))
    (not (wynik))
    =>
    (assert (wynik (klucz zinfandel_or_shiraz)))
)

(defrule ask-dinner-microwave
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
    (odpowiedz (pytanie dinner_microwave) (wartosc yes))
    (not (wynik))
    =>
    (assert (wynik (klucz three_liter_box_wine)))
)

(defrule ask-cooking-with-wine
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
    (odpowiedz (pytanie cooking_with_wine) (wartosc yes))
    (not (wynik))
    =>
    (assert (wynik (klucz sauvignon_blanc)))
)

(defrule ask-daily-or-collection
    (odpowiedz (pytanie cooking_with_wine) (wartosc no))
    (not (odpowiedz (pytanie daily_or_collection)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz daily_or_collection)
                     (typ jednokrotny)
                     (opcje daily_drinking wine_collection)))
)

;;; --- Daily Drinking Wine ---

(defrule ask-kool-aid-man
    (odpowiedz (pytanie daily_or_collection) (wartosc daily_drinking))
    (not (odpowiedz (pytanie kool_aid_man)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz kool_aid_man)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-kool-aid-yes
    (odpowiedz (pytanie kool_aid_man) (wartosc yes))
    (not (wynik))
    =>
    (assert (wynik (klucz argentinian_malbec)))
)

(defrule ask-eat-dirt
    (odpowiedz (pytanie kool_aid_man) (wartosc no))
    (not (odpowiedz (pytanie eat_dirt)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz eat_dirt)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-eat-dirt-yes
    (odpowiedz (pytanie eat_dirt) (wartosc yes))
    (not (wynik))
    =>
    (assert (wynik (klucz chinon_or_bourgueil)))
)

(defrule ask-spray-butter
    (odpowiedz (pytanie eat_dirt) (wartosc no))
    (not (odpowiedz (pytanie spray_butter)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz spray_butter)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-spray-butter-yes
    (odpowiedz (pytanie spray_butter) (wartosc yes))
    (not (wynik))
    =>
    (assert (wynik (klucz buttery_chardonnay)))
)

(defrule res-spray-butter-no
    (odpowiedz (pytanie spray_butter) (wartosc no))
    (not (wynik))
    =>
    (assert (wynik (klucz thnx_for_playing)))
)

;;; --- Wine Collection ---

(defrule ask-new-vs-old-world
    (odpowiedz (pytanie daily_or_collection) (wartosc wine_collection))
    (not (odpowiedz (pytanie new_vs_old)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz new_vs_old)
                     (typ jednokrotny)
                     (opcje old new what)))
)

(defrule res-new-vs-old-old
    (odpowiedz (pytanie new_vs_old) (wartosc old))
    (not (wynik))
    =>
    (assert (wynik (klucz bordeaux_or_burgundy)))
)

(defrule res-new-vs-old-new
    (odpowiedz (pytanie new_vs_old) (wartosc new))
    (not (wynik))
    =>
    (assert (wynik (klucz california_cabernet)))
)

(defrule res-new-vs-old-what
    (odpowiedz (pytanie new_vs_old) (wartosc what))
    (not (wynik))
    =>
    (assert (wynik (klucz thnx_for_playing)))
)

;;; --- At Home -> NO ---

(defrule ask-outside-occasion
    (odpowiedz (pytanie at_home) (wartosc no))
    (not (odpowiedz (pytanie outside_occasion)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz outside_occasion)
                     (typ jednokrotny)
                     (opcje special_occasions on_the_go)))
)

;;; --- Special Occasions ---

(defrule ask-special-occasion-type
    (odpowiedz (pytanie outside_occasion) (wartosc special_occasions))
    (not (odpowiedz (pytanie special_occasion_type)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz special_occasion_type)
                     (typ jednokrotny)
                     (opcje anniversary eloping birthday blind_date new_years)))
)

(defrule ask-anniversary-number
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
    (odpowiedz (pytanie anniversary_number) (wartosc first))
    (not (wynik))
    =>
    (assert (wynik (klucz california_pinot_noir)))
)

(defrule res-anniversary-second-plus
    (odpowiedz (pytanie anniversary_number) (wartosc second_plus))
    (not (wynik))
    =>
    (assert (wynik (klucz merlot)))
)

(defrule res-eloping
    (odpowiedz (pytanie special_occasion_type) (wartosc eloping))
    (not (wynik))
    =>
    (assert (wynik (klucz riesling_or_chenin_blanc)))
)

(defrule ask-birthday-old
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
    (odpowiedz (pytanie birthday_old) (wartosc yes))
    (not (wynik))
    =>
    (assert (wynik (klucz riesling_or_chenin_blanc)))
)

(defrule res-birthday-old-no
    (odpowiedz (pytanie birthday_old) (wartosc no))
    (not (wynik))
    =>
    (assert (wynik (klucz spanish_cava)))
)

(defrule res-blind-date
    (odpowiedz (pytanie special_occasion_type) (wartosc blind_date))
    (not (wynik))
    =>
    (assert (wynik (klucz spanish_cava)))
)

(defrule ask-new-years-alone
    (odpowiedz (pytanie special_occasion_type) (wartosc new_years))
    (not (odpowiedz (pytanie new_years_alone)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz new_years_alone)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-new-years-alone-yes
    (odpowiedz (pytanie new_years_alone) (wartosc yes))
    (not (wynik))
    =>
    (assert (wynik (klucz single_serve_box_wine)))
)

(defrule res-new-years-alone-no
    (odpowiedz (pytanie new_years_alone) (wartosc no))
    (not (wynik))
    =>
    (assert (wynik (klucz spanish_cava)))
)

;;; --- On The Go ---

(defrule ask-on-the-go-type
    (odpowiedz (pytanie outside_occasion) (wartosc on_the_go))
    (not (odpowiedz (pytanie on_the_go_type)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz on_the_go_type)
                     (typ jednokrotny)
                     (opcje camping restaurant drinking_in_public)))
)

(defrule res-camping
    (odpowiedz (pytanie on_the_go_type) (wartosc camping))
    (not (wynik))
    =>
    (assert (wynik (klucz three_liter_box_wine)))
)

(defrule res-drinking-in-public
    (odpowiedz (pytanie on_the_go_type) (wartosc drinking_in_public))
    (not (wynik))
    =>
    (assert (wynik (klucz single_serve_box_wine)))
)

(defrule ask-restaurant-window
    (odpowiedz (pytanie on_the_go_type) (wartosc restaurant))
    (not (odpowiedz (pytanie order_from_window)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz order_from_window)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-order-from-window-yes
    (odpowiedz (pytanie order_from_window) (wartosc yes))
    (not (wynik))
    =>
    (assert (wynik (klucz three_liter_box_wine)))
)

(defrule ask-restaurant-fancy
    (odpowiedz (pytanie order_from_window) (wartosc no))
    (not (odpowiedz (pytanie restaurant_fancy)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz restaurant_fancy)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-restaurant-fancy-no
    (odpowiedz (pytanie restaurant_fancy) (wartosc no))
    (not (wynik))
    =>
    (assert (wynik (klucz single_serve_box_wine)))
)

(defrule ask-pronounce-menu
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
    (odpowiedz (pytanie pronounce_menu) (wartosc no))
    (not (wynik))
    =>
    (assert (wynik (klucz cotes_du_rhone)))
)

(defrule ask-into-cults
    (odpowiedz (pytanie pronounce_menu) (wartosc yes))
    (not (odpowiedz (pytanie into_cults)))
    (not (pytanie))
    (not (wynik))
    =>
    (assert (pytanie (klucz into_cults)
                     (typ jednokrotny)
                     (opcje yes no)))
)

(defrule res-into-cults-yes
    (odpowiedz (pytanie into_cults) (wartosc yes))
    (not (wynik))
    =>
    (assert (wynik (klucz sine_qua_non_or_cayuse)))
)

(defrule res-into-cults-no
    (odpowiedz (pytanie into_cults) (wartosc no))
    (not (wynik))
    =>
    (assert (wynik (klucz cotes_du_rhone)))
)
;;; ==========================================