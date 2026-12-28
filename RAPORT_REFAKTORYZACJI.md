# Raport z Refaktoryzacji Kodu

Celem dokumentu jest szczegółowe objaśnienie zmian dokonanych w kodzie w ramach Fazy 1.

Zgodnie z naszym porozumieniem, **nie dodano żadnej nowej funkcjonalności (logiki biznesowej) ani nie zmieniono wyglądu aplikacji**. Cel był jeden: wyeliminować "monolit", z jakim się mierzyliśmy, aby chronić nasz projekt przed paraliżującymi konfliktami w kontroli wersji (tzw. Git merge conflicts), gdy Osoby B i C dołączą do pisania kodu bazy danych.

## Dlaczego wykonaliśmy refaktoryzację?

Cały wspaniały i poprawnie działający prototyp znajdował się w jednym pliku `lib/main.dart` mającym **ponad 2634 linijki kodu**. Praca 3 osób na jednym pliku w architekturze klient-serwer byłaby technicznie niemożliwa.

## Co dokładnie zostało zmienione?

Rozbiliśmy kod na małe, odizolowane paczki według standardów projektowania we Flutterze (Clean Architecture). 

### 1. Naprawa Błędu Motywu (`core/theme/app_theme.dart`)
Oryginalnie plik `app_theme.dart` został błędnie nadpisany kopią całego pliku `main.dart`, co generowało błędy ("AppTheme is undefined"). 
*   **Rozwiązanie:** Odbudowaliśmy czystą klasę `AppTheme` definiującą wszystkie kolory prototypu (np. `primaryGreen`, `accentCoral`, `softCoralBg`).

### 2. Wyodrębnienie Modeli Danych (`lib/models/`)
Zamiast trzymać struktury klas na samej górze pliku ekranu, przenieśliśmy je do:
*   `models/stamp_card_model.dart`
*   `models/activity_log_item.dart`

Dzięki temu Osoba B (Backend) będzie mogła dopisać do tych plików funkcje "odczytu z JSON'a" bez dotykania Twojego kodu odrysowującego ekran (UI).

### 3. Wyodrębnienie Elementów Graficznych (`lib/widgets/`)
Customowe klasy odpowiedzialne za precyzyjne "rysowanie" (Canvas) za pomocą `CustomPainter` przeniesiono do niezależnych plików:
*   `ticket_divider.dart` (z wbudowanym malarzem linii przerywanej)
*   `dashed_circle_painter.dart`
*   `scanner_reticle_painter.dart` (zmieniono tu odwołanie na poprawne, pobierające kolor z naprawionego `app_theme.dart`).

### 4. Wyodrębnienie Ekranów Aplikacji (`lib/screens/`)
To tutaj znajdowała się lwia część 2600 linijek kodu. Monolit podzieliliśmy na dwa logiczne działy funkcjonalne:

*   **Sekcja Klienta (`screens/member/`)**:
    *   `member_wallet_screen.dart`
    *   `member_scan_screen.dart`
    *   `member_profile_screen.dart`
*   **Sekcja Biznesowa (`screens/business/`)**:
    *   `business_analytics_screen.dart`
    *   `business_scanner_screen.dart`

Każdy z powyższych plików zawiera dokładnie ten sam potężny kod odpowiedzialny za makietę (dialogi, guziki, QR kody), który stworzyłeś/aś wcześniej. Jedyne, co zostało dopisane na samej górze tych plików, to niezbędne **importy** do klas i paczek użytych w wyciętym bloku kodu.

### 5. Oczyszczenie `main.dart`
Dzięki tym wszystkim przeniesieniom, Twój plik `main.dart` to teraz szczupły (poniżej 500 linijek kodu) i czytelny plik zarządczy. Zawiera on wyłącznie:
1. Blok importów podzielonych paczek.
2. Metodę inicjalizacyjną `runApp()`.
3. Klasę `LoyalApp` przypinającą `lightTheme`.
4. Klasę `MainShell` – główny, stanowy szkielet (Scaffold) odpowiedzialny za "Hardcoded" listę kart, Timer Ntfy (będący tymczasowym rozwiązaniem), dolne paski nawigacji (NavigationBar) oraz mechanizm przełączania widoków z Klienta na Biznes.
