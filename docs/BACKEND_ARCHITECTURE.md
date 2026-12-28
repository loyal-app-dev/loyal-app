# Architektura Backendu (Firebase Data Connect)

W projekcie LOYAL zrezygnowano z tradycyjnej, nierelacyjnej bazy Firestore (NoSQL) na rzecz nowoczesnej usługi **Firebase Data Connect**, której fundamentem jest **Cloud SQL (PostgreSQL)**.

## Dlaczego Data Connect?
Programy lojalnościowe to systemy wysoce relacyjne (Użytkownik posiada Karty, Karty należą do Sklepu, Sklep ma Właściciela). Relacyjne podejście zapewnia poprawność danych i pozwala uniknąć duplikacji (częstej w systemach NoSQL). Dodatkowo zyskujemy wsparcie dla zapytań GraphQL.

## Z czego składa się Backend?

### 1. `dataconnect/schema/schema.gql`
Plik ten to źródło prawdy dla naszej bazy danych (Single Source of Truth). Definiuje on za pomocą dyrektywy `@table` (np. `User`, `Business`, `StampCard`) jak wyglądają tabele w Postgresie.

### 2. `dataconnect/default_connector/`
To miejsce, gdzie definiujemy logikę:
- **`queries.gql`**: Instrukcje "SELECT", np. pobranie całego portfela użytkownika (`GetMemberWallet`).
- **`mutations.gql`**: Instrukcje "INSERT/UPDATE/DELETE", np. przypisanie nowego stempla (`AddStamp`).

### 3. `lib/dataconnect_generated/`
Katalog **całkowicie wygenerowany automatycznie**. Zawiera SDK (kod w języku Dart), utworzone na podstawie naszych plików `.gql` po uruchomieniu polecenia `firebase dataconnect:sdk:generate`. Należy importować funkcje wyłącznie z pliku `default.dart`.

## Praca w Zespole
- Jeśli chcesz dodać nową tabelę lub pole do bazy – **nie edytuj kodu w `lib/`**.
- Zmodyfikuj pliki w katalogu `dataconnect/`.
- Uruchom ponownie `firebase dataconnect:sdk:generate`.
