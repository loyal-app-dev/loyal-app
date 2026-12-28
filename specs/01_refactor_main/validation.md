# Kryteria akceptacji (Walidacja)
1. Kod kompiluje się bez błędów (lub zawiera te same lint-warningi co wcześniej, ale nic nie blokuje uruchomienia).
2. Rozmiar `lib/main.dart` wynosi poniżej 500 linii kodu.
3. Zachowane jest poprawne zachowanie aplikacji po przełączaniu między trybami `MEMBER` i `BUSINESS`.
4. Żadne stare funkcjonalności ("mockowane" dane) nie zginęły po refaktoryzacji.