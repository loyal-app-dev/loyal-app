# Wymaganie biznesowe: Wdrożenie Menedżera Stanu (Provider)

## Cel
Oderwanie logiki i przechowywania danych ("stanu") od elementów rysujących ekran (UI). Usunięcie wszystkich zmiennych stanowych (jak lista kart, liczba klientów) i logiki biznesowej z `MainShell`.

## User Stories / Wymagania
- Jako deweloper chcę, aby aplikacja używała sprawdzonego wzorca State Management, co pozwoli na łatwe i bezkolizyjne wpięcie logowania Firebase w przyszłości.
- Menedżer stanu ma udostępniać listę posiadanych kart (portfel) oraz statystyki dla biznesu.
- Ekran główny nie musi już wywoływać `setState()` po całym drzewie widżetów.

## Uwagi
Zadanie nie zmienia jeszcze mechaniki (dane pozostają wciąż mockowane/zahardcodowane i resetują się po restarcie aplikacji), przygotowujemy jedynie czystą infrastrukturę, do której Osoba B wepnie prawdziwe strumienie z bazy danych.