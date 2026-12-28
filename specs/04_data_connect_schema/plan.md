# Execution Plan - Schema & Queries

- [x] Step 1: Write the GraphQL schema definition in `dataconnect/schema/schema.gql` reflecting Users, Businesses, and StampCards.
- [x] Step 2: Write mutations (e.g. `CreateUser`) and queries (e.g. `GetMemberWallet`) in `dataconnect/schema/`.
- [x] Step 3: Inform the user to run `firebase dataconnect:sdk:generate` in the terminal to build the Dart types.
- [x] Step 4: Inject the Data Connect SDK into `LoyaltyProvider` and hook up `GetMemberWallet` to replace the mock.