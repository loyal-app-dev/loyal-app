# Validation Criteria

1. The `firebase dataconnect:sdk:generate` command executes successfully without schema errors.
2. The generated Dart code is present in the `lib/` directory.
3. The Member Wallet UI successfully loads an empty list (or seeded data) directly from the Cloud Postgres database instead of local hardcoded mock data.