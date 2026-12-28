# Propozycja Podziału Prac (Projekt LOYAL)

Projekt znajduje się obecnie w fazie 0.1 (Proof of Concept - działający interfejs w jednym pliku `main.dart`). Celem zespołu jest doprowadzenie aplikacji do wersji 1.0 (produkcyjnej) posiadającej poprawną architekturę, backend oraz system ról.

Poniższy podział prac uwzględnia 3 osoby (Osoba A, Osoba B, Osoba C). Osoba A, która wykonała największą pracę początkową (inicjalizacja repozytorium, stworzenie potężnego prototypu UI i mocków logiki w v0.1), ma przydzieloną relatywnie mniejszą objętość nowych zadań "czysto programistycznych", aby skupić się na nadzorze całości.

---

## Osoba A (Inicjator projektu / UI & Architektura Głównej Nawigacji)
**Kontekst:** Włożyła już mnóstwo pracy w obecny wygląd aplikacji i zachowanie ekranów, więc najlepiej zna ułożenie widoków.
**Rola:** Team Lead / Frontend (Nawigacja)

*   **Zadanie 1: Refaktoryzacja `main.dart` (Faza 1)**
    *   Rozbicie obecnego monolitu (ponad 2600 linii kodu) na osobne pliki i katalogi (`lib/models`, `lib/screens/member`, `lib/screens/business`, `lib/widgets`).
    *   *Uwaga:* To zadanie warto wykonać jako pierwsze i scalić do repozytorium (branch `main`), zanim pozostałe osoby zaczną pisać swój kod, aby uniknąć gigantycznych konfliktów (tzw. merge conflicts).
*   **Zadanie 2: State Management (Nawigacja i Shell)**
    *   Wdrożenie wybranego menedżera stanu (np. Provider lub Riverpod) dla widoku `MainShell` (zastąpienie `setState` do przełączania trybu biznes/klient).
*   **Zadanie 3: Code Review i integracja UI**
    *   Nadzór nad tym, czy podpięcie bazy danych i logowania (robione przez Osobę B i C) nie "psuje" zaprojektowanego wcześniej w v0.1 interfejsu.

---

## Osoba B (Backend & Bezpieczeństwo)
**Kontekst:** Przejmuje na siebie "kręgosłup" techniczny aplikacji, wpinając prototyp w prawdziwą bazę danych.
**Rola:** Backend Developer (Firebase / Supabase)

*   **Zadanie 1: Autoryzacja i Rejestracja (Auth)**
    *   Zbudowanie ekranów: Login, Rejestracja, Odzyskiwanie hasła.
    *   Integracja z systemem autoryzacji (np. Firebase Authentication).
    *   Logika przypisywania ról w bazie (identyfikacja czy loguje się "Konto Biznesowe" czy "Klient"). Usunięcie "magicznego przycisku" zmieniającego role w locie na rzecz bezpiecznej nawigacji po poprawnym zalogowaniu.
*   **Zadanie 2: Architektura Bazy Danych (Firestore/Supabase)**
    *   Zaprojektowanie i wdrożenie schematów w bazie danych:
        *   Tabela/Kolekcja `Users` (dane profili).
        *   Tabela/Kolekcja `Businesses` (wizytówki sklepów).
        *   Tabela/Kolekcja `Wallets/Stamps` (relacja kto, ile pieczątek ma w jakim sklepie).
*   **Zadanie 3: Logika zarządzania profilem (Member Profile)**
    *   Podpięcie ekranu profilu z wersji 0.1 pod działający backend (zmiana hasła, zmiana danych, wylogowywanie).

---

## Osoba C (Logika Biznesowa & Silnik QR)
**Kontekst:** Odpowiada za kluczową wartość biznesową aplikacji – system dodawania pieczątek, weryfikacji i generowania poprawnych (bezpiecznych) kodów QR.
**Rola:** Core Feature Developer

*   **Zadanie 1: System Skanowania i Generowania QR (Security)**
    *   Przepisanie obecnego statycznego payloadu z v0.1 (np. `LOYAL|REWARD|...`) na bezpieczne, jednorazowe tokeny (np. generowanie JWT z krótkim czasem życia).
    *   Podpięcie czytnika `mobile_scanner` po stronie Biznesu tak, by walidował odebrany token z bazą danych (np. czy kod nie został już użyty).
*   **Zadanie 2: Zarządzanie Pieczątkami (State + Backend)**
    *   Logika zapisywania "podbitej" pieczątki w bazie danych (we współpracy z Osobą B).
    *   Logika resetowania pieczątek po przyznaniu nagrody.
*   **Zadanie 3: Panel Analityczny Biznesu (Business Analytics)**
    *   Zastąpienie statycznych (zahardcodowanych) statystyk w "Grid 2x2" ("Stamps given", "Unique customers") danymi zaciąganymi na żywo z bazy.
    *   Zastąpienie hacku z `ntfy.sh` w `activityLogs` na nasłuchiwanie w czasie rzeczywistym z bazy danych (np. `StreamBuilder` z Firestore dla logów najnowszych transakcji).
