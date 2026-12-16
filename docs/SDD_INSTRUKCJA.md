# Instrukcja korzystania z SDD (Spec Driven Development)

Spec Driven Development (SDD) to metodyka pracy z asystentami AI (LLM), która zapobiega tworzeniu chaotycznego kodu ("spaghetti code"). Zamiast prosić sztuczną inteligencję o "napisanie funkcji", najpierw zmuszamy ją do stworzenia planu architektonicznego, który człowiek może zweryfikować.

Projekt LOYAL jest w pełni zintegrowany ze środowiskiem SDD.

## Jak pracować z SDD w tym projekcie?

Cały proces dzieli się na dwie fazy: **Planowanie (Specyfikacja)** i **Implementacja (Kodowanie)**.

### Faza 1: Planowanie (Polecenie `feature`)
Jeśli chcesz dodać nową funkcjonalność (np. logowanie przez Firebase):
1. Otwórz czat z asystentem AI i użyj komendy **`feature`** (np. *"Wykonaj polecenie feature dla logowania Firebase"*).
2. Agent **nie wygeneruje** żadnego kodu. Zamiast tego stworzy folder `specs/nazwa_funkcji/` i przygotuje 4 pliki:
   * `requirement.md` (Wymagania biznesowe - co robimy)
   * `spec.md` (Specyfikacja techniczna - jakich bibliotek użyjemy, jak zbudujemy modele)
   * `plan.md` (Checklista - krok po kroku)
   * `validation.md` (Jak przetestujemy, czy działa)
3. Przejrzyj te pliki. Jako programista, masz prawo nanieść poprawki do `spec.md` (np. zmienić strukturę bazy) przed przejściem dalej.

### Faza 2: Implementacja (Polecenie `implement`)
Gdy plan z Fazy 1 jest przez Ciebie zaakceptowany:
1. Użyj komendy **`implement`** (np. *"Wykonaj implement dla kroku 1 z zadania logowania"*).
2. Agent przeczyta `spec.md` oraz `plan.md` i napisze kod **wyłącznie** dla obecnego (nieodhaczonego) kroku.
3. Gdy kod zostanie wygenerowany poprawnie, agent sam postawi ptaszka `[x]` przy zrealizowanym kroku w `plan.md`.
4. Powtarzaj ten proces dla kolejnych kroków, aż cały plan zostanie zrealizowany.

## Co robić w przypadku błędów?
* Gdy kod ma błędy (nie kompiluje się), użyj polecenia **`quickfix`** zamiast kazać agentowi pisać całą klasę od nowa.
* Jeśli obrana architektura w `spec.md` okazała się niemożliwa do wdrożenia w połowie zadania, użyj polecenia **`replan`**, by asystent zaktualizował dokumentację zanim napisze kolejną linijkę kodu.

## Ważne zasady językowe
* Wszelka dokumentacja dla ludzi (pliki w `docs/`) oraz **komentarze w kodzie** są pisane w języku **Polskim**.
* Cały system SDD (pliki w `.gemini/`, foldery `specs/`) jest zarządzany przez agenta i musi pozostawać w języku **Angielskim**. Daje to gwarancję, że model AI najlepiej zrozumie złożone kwestie architektoniczne.