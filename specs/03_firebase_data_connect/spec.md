# Technical Specification: Firebase Data Connect (Postgres) + Auth

## Packages
- Remove `cloud_firestore` (as we are shifting from NoSQL to PostgreSQL).
- Keep `firebase_core`, `firebase_auth`.
- Add `firebase_data_connect` (to connect to Cloud SQL Postgres).

## Architecture & Workflow (Data Connect)
Unlike traditional Firebase NoSQL (where collections are made on the fly), **Data Connect** is schema-driven. 

### Backend Schema (`dataconnect/schema.gql`):
We will define relational tables via GraphQL directives provided by Firebase Data Connect:
1. `User` (id, email, role: 'MEMBER' | 'BUSINESS').
2. `BusinessProfile` (id, name, ownerId).
3. `StampCard` (id, businessId, ruleText, maxStamps, currentStamps, etc.).

### Application Structure (`lib/services/` & `lib/screens/`):
1. **Auth Service (`lib/services/auth_service.dart`)**:
   - Handles `FirebaseAuth` login/register.
   - Upon registration, calls a Data Connect mutation (e.g. `CreateUser`) to insert the user record into the PostgreSQL database.
2. **Auth Gate & Screens**:
   - `auth_gate.dart`, `login_screen.dart`, `register_screen.dart`.
   - The UI will route the user based on the `role` pulled securely from the Postgres table.

## Prerequisites (User Action)
- User must execute `flutterfire configure`.
- User must run `firebase init dataconnect` locally to scaffold the `dataconnect/` folder for Postgres setup.