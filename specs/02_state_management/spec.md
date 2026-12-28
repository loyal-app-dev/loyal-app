# Specyfikacja Techniczna: State Management (Provider)

## Architektura i Wybrana Biblioteka
- Zastosujemy pakiet `provider` (standardowy, najszerzej wspierany przez Google menedżer stanu).

## Nowe Pliki / Zmiany
1. **Aktualizacja Zależności:**
   - Dodanie `provider: ^6.1.2` do `pubspec.yaml`.

2. **Nowy moduł State (w katalogu `lib/providers/`):**
   - Utworzenie pliku `loyalty_provider.dart`.
   - Zdefiniowanie klasy `LoyaltyProvider extends ChangeNotifier`.
   - Przeniesienie zmiennych z `MainShell`: `walletCards`, `activityLogs`, `totalStampsGiven`, `uniqueCustomers`, `totalRewardsRedeemed`.
   - Zdefiniowanie metod wywoływanych przy akcjach: `addStampLocally()`, `redeemRewardLocally()`, `addNewCardLocally()`. 
   - Wewnątrz tych metod będzie wywoływane `notifyListeners()`. 
   - *Uwaga:* Logika z `ntfy.sh` zostaje wycięta/zakomentowana, ponieważ synchronizacja przejdzie w przyszłości na Firebase. W tym zadaniu skupiamy się na czystej logice offline UI.

3. **Aktualizacja `lib/main.dart`:**
   - W metodzie `main()`, obudowanie `LoyalApp` w `ChangeNotifierProvider`, dostarczający instancję `LoyaltyProvider` do całej aplikacji.
   - Refaktoryzacja `MainShell`: Przerobienie go tak, by korzystał z `context.watch<LoyaltyProvider>()` lub `Consumer` do odczytu danych (np. listy kart dla `MemberWalletScreen`), zamiast przekazywać całą logikę jako wskaźniki na metody.
   
4. **Aktualizacja Widoków (Screens):**
   - Pozbycie się zbędnych callbacków (np. `onCardsChanged`, `onAddCard` przekazywanych z konstruktora) na rzecz bezpośredniego wywoływania metod z providera z użyciem `context.read<LoyaltyProvider>()`.