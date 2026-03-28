# New Relic monitoring module

This module handles the Azure-side prerequisites for the New Relic integration:

- user-assigned managed identity
- federated credential for AKS Workload Identity
- least-privilege access to the cluster-specific Key Vault

It intentionally does not push New Relic license values into Terraform state. The corresponding Kubernetes and Helm resources live in the environment `cluster-addons` roots and consume the outputs from this module.