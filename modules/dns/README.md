# DNS module

Supports the mixed DNS ownership model used by this repository:

- create repo-owned public or private Azure DNS zones
- reference pre-existing zone IDs managed elsewhere
- optionally link created private zones to VNets

The module does not create role assignments. Those are created in the environment roots so the exact principal, scope, and rationale remain explicit and reviewable.