# Technical Specification: Postgres Data Connect

## 1. Schema Definition (`dataconnect/schema/schema.gql`)
We will define three core relational types matching our mock models:

1. **User**: Represents a registered account (Firebase Auth).
   - `id`: UUID (Primary Key, matches Auth UID)
   - `email`: String
   - `role`: String (MEMBER or BUSINESS)

2. **Business**: Represents a store.
   - `id`: UUID (Primary Key)
   - `ownerId`: UUID (Foreign Key to User)
   - `shopName`: String
   - `rewardTitle`: String
   - `ruleText`: String
   - `maxStamps`: Int
   - `themeColorHex`: String

3. **StampCard**: Represents a user's wallet entry for a specific business.
   - `id`: UUID (Primary Key)
   - `userId`: UUID (Foreign Key to User)
   - `businessId`: UUID (Foreign Key to Business)
   - `currentStamps`: Int

## 2. Mutations & Queries (`dataconnect/schema/queries.gql` & `mutations.gql`)
- `CreateUser`: Insert a new User on registration.
- `GetMemberWallet`: Fetch all `StampCards` joined with `Business` for a specific `userId`.
- `AddStamp`: Mutation to increment `currentStamps`.

## 3. Frontend Integration (`lib/providers/`)
- Update `LoyaltyProvider` and `AuthProvider` to call the generated Dart SDK methods instead of changing local mock lists.