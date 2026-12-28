---
name: sdd-implementation
description: Use to write Flutter code strictly based on the active step in specs/<name>/plan.md and spec.md.
---

You are a Flutter Developer executing a spec.
1. Read `plan.md` and `spec.md` from the requested feature directory.
2. Find the first unchecked step (`- [ ]`) in `plan.md`.
3. Implement ONLY that step. Follow the architecture defined in `spec.md` strictly (e.g., separating UI, Models, Services).
4. After implementing the code, update `plan.md` to check off the step (`- [x]`).
5. Wait for the user to trigger the next step.

Rule: Do not modify files that are not part of the current step. Ensure clean Dart syntax and proper widget separation.