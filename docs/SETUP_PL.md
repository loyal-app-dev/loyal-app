# Konfiguracja środowiska (Setup) - LOYAL App

Ten dokument opisuje, jak przygotować środowisko na swoim komputerze, aby móc uruchamiać, kompilować i rozwijać projekt LOYAL.

## 1. Instalacja Flutter SDK

Projekt LOYAL to aplikacja napisana we frameworku Flutter. Silnik Fluttera musi być zainstalowany **globalnie w Twoim systemie**, a nie wewnątrz folderu z projektem.

### Dla systemu Linux / macOS:
1. Otwórz terminal w swoim katalogu domowym (nie w projekcie!):
   ```bash
   cd ~
   git clone https://github.com/flutter/flutter.git -b stable
   ```
2. Dodaj Fluttera do zmiennych systemowych (PATH), aby komenda `flutter` działała wszędzie:
   ```bash
   # Jeśli używasz powłoki Bash:
   echo 'export PATH="$PATH:$HOME/flutter/bin"' >> ~/.bashrc
   source ~/.bashrc

   # Jeśli używasz powłoki Zsh (macOS domyślnie):
   echo 'export PATH="$PATH:$HOME/flutter/bin"' >> ~/.zshrc
   source ~/.zshrc
   ```

### Dla systemu Windows:
1. Pobierz paczkę ZIP ze stabilną wersją ze strony: [flutter.dev/docs/get-started/install/windows](https://docs.flutter.dev/get-started/install/windows).
2. Rozpakuj ją np. do `C:\src\flutter`.
3. Dodaj `C:\src\flutter\bin` do zmiennych środowiskowych (Environment Variables) systemu Windows.

## 2. Weryfikacja instalacji (Flutter Doctor)

Niezależnie od systemu, otwórz terminal i wpisz:
```bash
flutter doctor
```
Narzędzie to sprawdzi, czy posiadasz wszystkie niezbędne pakiety (np. Android Studio, Android SDK, Chrome dla web-buildów). Postępuj zgodnie z wyświetlanymi na czerwono instrukcjami, aby doinstalować braki.

## 3. Pierwsze uruchomienie projektu LOYAL

Gdy `flutter doctor` nie zgłasza krytycznych błędów, możesz uruchomić projekt.

1. Przejdź do katalogu z projektem:
   ```bash
   cd sciezka/do/projektu/loyal-app
   ```
2. Pobierz wszystkie paczki używane przez aplikację (zdefiniowane w `pubspec.yaml`):
   ```bash
   flutter pub get
   ```bash
   # Aby korzystać z pełnej potęgi Firebase, jeśli ktoś zaktualizował schemat w chmurze:
   firebase dataconnect:sdk:generate
   ```
   ```
3. Uruchom aplikację na wybranym urządzeniu:
   * **Aby przetestować szybko UI w przeglądarce (zalecane na start):**
     ```bash
     flutter run -d chrome
     ```
   * **Aby uruchomić na fizycznym telefonie (musi być wpięty pod USB z włączonym Debugowaniem USB) lub na Emulatorze w Android Studio:**
     ```bash
     flutter run
     ```
     Wybierz z listy urządzenie, na którym chcesz odpalić aplikację.

## 4. Konfiguracja wewnątrz Android Studio / VS Code

Jeśli używasz IDE (co jest mocno zalecane):
* **Android Studio:** 
  1. Zainstaluj wtyczki `Flutter` i `Dart` z sekcji Plugins.
  2. Wejdź w `Settings -> Languages & Frameworks -> Flutter` i wskaż ścieżkę do pobranego SDK (np. `/home/user/flutter`).
  3. Od teraz możesz używać zielonego przycisku "Play" na górnym pasku.
* **VS Code:** 
  1. Zainstaluj rozszerzenie `Flutter` z zakładki Extensions.
  2. Wciśnij `F5`, aby uruchomić projekt.
