# Porównanie architektury LOYAL (Stan obecny v0.1 vs Docelowy v1.0)

Dokument ten zestawia obecny stan projektu (zgodny z raportem twórcy dla wersji 0.1 - Proof of Concept / MVP) z wymaganiami architektonicznymi niezbędnymi do wdrożenia pełnoprawnej wersji 1.0.

## 1. Struktura plików i kodu (Architektura)

*   **Obecnie (v0.1):** 
    Jeden gigantyczny plik `lib/main.dart` (ok. 2600 linijek), w którym znajduje się wszystko: modele danych, logika biznesowa, wywołania sieciowe (HTTP), interfejs klienta (Member), interfejs biznesu (Business), czytniki kodów QR i okna dialogowe. Jest to dobre podejście do szybkiego prototypowania (tzw. mockup), ale uniemożliwia rozbudowę w zespole.
*   **Docelowo (v1.0):** 
    Kod rozbity na logiczne moduły (katalogi) zgodnie z dobrymi praktykami Fluttera:
    *   `lib/models/` (klasy np. `StampCardModel`, `ActivityLogItem`)
    *   `lib/screens/member/` (widoki portfela i skanera klienta)
    *   `lib/screens/business/` (widoki analityki i skanera dla biznesu)
    *   `lib/widgets/` (współdzielone mniejsze elementy, np. przyciski, okna dialogowe)
    *   `lib/services/` (połączenia z bazą danych i logiką sieciową)
    *   `lib/core/theme/` (motywy i kolory)

## 2. Pamięć i Baza danych (Persystencja)

*   **Obecnie (v0.1):** 
    Dane wizytówek i statystyk wpisane na sztywno ("Mocki") w pamięci podręcznej (RAM) aplikacji (`initState`). Każde zamknięcie aplikacji bezpowrotnie resetuje zebrane pieczątki oraz nowe karty do stanu domyślnego.
*   **Docelowo (v1.0):** 
    Zastosowanie trwałej bazy danych w chmurze (np. Firebase Firestore / Supabase). Profil użytkownika, jego karty i pieczątki są pobierane z serwera po zalogowaniu, a w celu optymalizacji – częściowo keszowane w bezpiecznym magazynie na urządzeniu (np. `Flutter Secure Storage`).

## 3. Synchronizacja i komunikacja (Backend)

*   **Obecnie (v0.1):** 
    Wykorzystanie lekkiego, tymczasowego protokołu HTTP na darmowym kanale (`ntfy.sh`). Synchronizacja oparta na cyklicznym odpytywaniu (Long-polling co 2 sekundy). Rozwiązanie mocno zużywające baterię, odpowiednie wyłącznie do testów działania interfejsu (preview).
*   **Docelowo (v1.0):** 
    Prawdziwy backend typu BaaS. Bazy takie jak Firestore natywnie wspierają strumieniowanie danych w czasie rzeczywistym (WebSockets). Aplikacja "nasłuchuje" zmian (np. wbicia pieczątki przez sprzedawcę) i odświeża UI natychmiast bez sztucznych Timerów, działając wydajnie w tle.

## 4. Zarządzanie stanem (State Management)

*   **Obecnie (v0.1):** 
    Cały stan (od statystyk biznesowych po portfel klienta) trzymany w nadrzędnym widoku `MainShell` (StatefulWidget) i przepychany w dół drzewa widgetów ("prop-drilling"). Zmiany wywoływane przez globalne `setState()`.
*   **Docelowo (v1.0):** 
    Wdrożenie dedykowanego menedżera stanu (np. **Provider**, **Riverpod** lub **BLoC**). Logika dodawania pieczątek, odświeżania statystyk i obsługi sesji zostanie odseparowana od kodu malującego interfejs użytkownika. 

## 5. Bezpieczeństwo i role (Autoryzacja)

*   **Obecnie (v0.1):** 
    Aplikacja nie posiada weryfikacji tożsamości. Role (BUSINESS / MEMBER) przełącza się zwykłym przyciskiem w nagłówku w celach prezentacyjnych. Kody QR generowane są z zaszytym jawnym tekstem, co pozwala na łatwe oszustwa (nabijanie własnych pieczątek). Edycja profilu to tylko "preview" wizualne.
*   **Docelowo (v1.0):** 
    Pełnoprawny system kont (np. Firebase Auth). Po starcie aplikacji weryfikowany jest status konta (Klient vs Sklep) i ładuje się przypisany, zablokowany panel. Kody QR oparte są o dynamiczne, kryptograficznie zabezpieczone tokeny (Time-based / JWT), co uniemożliwi ich kopiowanie i samodzielne przypisywanie nagród.
