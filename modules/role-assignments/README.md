# Role assignments module

This module standardizes Azure RBAC assignment creation. Callers are expected to keep the grant rationale next to the assignment definition and to copy the same grant into `docs/ROLE_ASSIGNMENTS.md`.

Each assignment object contains:

- `principal_description`
- `role_definition_name`
- `scope`
- `rationale`

That keeps the least-privilege model explicit and reviewable.