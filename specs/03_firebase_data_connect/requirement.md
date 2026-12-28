# Requirement: Firebase Data Connect (PostgreSQL) & Authentication

## Goal
Implement identity access and backend storage utilizing **Firebase Data Connect (SQL Connect/PostgreSQL)** instead of Firestore (NoSQL). This will allow strongly-typed, relational schemas which are optimal for complex loyalty relationships (Store -> Card -> Stamps) and future feature sets (e.g. customized store images in Cloud Storage).

## User Stories
- As a user, I want to securely log in using email/password so my loyalty wallet is stored safely in a relational database.
- As a developer, I want to define my database schema using GraphQL syntax, so that Firebase automatically provisions a Cloud SQL PostgreSQL instance and generates type-safe Dart SDK models.
- As a developer, I want to structure the system relations (Users, Businesses, Cards) relationally rather than repeating data (NoSQL style).