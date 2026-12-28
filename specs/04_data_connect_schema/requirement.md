# Requirement: Relational Database Schema (Data Connect)

## Goal
Replace in-memory mocked loyalty data with a cloud-hosted relational database using Firebase Data Connect (PostgreSQL). We need to properly define entities and relations via GraphQL schemas, generate the Data Connect SDK, and migrate our frontend provider logic to use these real cloud endpoints.

## User Stories
- As a Developer, I want to define typed tables for `User`, `Business`, and `StampCard` using GraphQL so that Postgres schemas are generated.
- As a Member, I want my collected stamps and cards to persist across app sessions.
- As a Business, I want to store my unique QR code details and reward rules in the database, updating them globally for all users.