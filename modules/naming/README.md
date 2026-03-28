# Naming module

This wrapper keeps the repository coupled to the official `Azure/naming/azurerm` module while exposing a smaller interface for the Azure Kubernetes platform roots.

## Inputs

- `prefix`: optional naming prefix
- `application_name`: short platform or workload code
- `environment`: environment name
- `region_short`: short region code
- `instance`: instance suffix to keep naming extensible
- `unique_seed`: deterministic uniqueness seed for globally unique Azure resources

## Outputs

- `names`: common resource names used by the shared and environment roots
- `official_outputs`: full official module output object for advanced consumers
