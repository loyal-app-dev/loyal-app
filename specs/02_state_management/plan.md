# Plan Działania (Taski) - State Management

- [x] Krok 1: Dodanie paczki `provider` do `pubspec.yaml` oraz wykonanie `flutter pub get`.
- [x] Krok 2: Utworzenie katalogu `lib/providers/` oraz pliku `loyalty_provider.dart` i zaprogramowanie klasy `LoyaltyProvider` (przeniesienie mockowanych danych i metod logiki z `MainShell`).
- [x] Krok 3: Wstrzyknięcie `ChangeNotifierProvider` u samego szczytu drzewa aplikacji w `lib/main.dart` (`main()`).
- [x] Krok 4: Usunięcie przestarzałego stanu, mocków i wywołań sieciowych (Timer/ntfy.sh) z `MainShell` w `lib/main.dart`. Odczytywanie danych z Providera.
- [x] Krok 5: Aktualizacja widoków podrzędnych (`MemberWalletScreen`, `BusinessScannerScreen`, etc.), aby pobierały i zmieniały dane bezpośrednio przez `context.read/watch`, usunięcie nieużywanych już "callbacków" z ich konstruktorów.