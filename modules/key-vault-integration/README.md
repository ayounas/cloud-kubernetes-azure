# Key Vault integration module

Creates a per-cluster Azure Key Vault with secure defaults:

- RBAC authorization enabled
- purge protection enabled
- soft delete enabled

The module intentionally does not create sensitive secret values. Instead it exposes the expected secret and certificate URIs so external secret population workflows can fill the vault without leaking secrets into Terraform state.
