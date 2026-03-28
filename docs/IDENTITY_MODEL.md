# Identity model

## AKS identities

The implementation uses the native identities that AKS exposes:

- control plane system-assigned managed identity
- kubelet managed identity for image pull
- AKS Application Routing managed identity
- workload-specific user-assigned identities with federated credentials

## Workload Identity

AKS is configured with:

- OIDC issuer enabled
- Microsoft Entra Workload Identity enabled

Workloads that need Azure access should use a dedicated user-assigned managed identity plus a federated credential bound to a Kubernetes service account.

## New Relic

The `monitoring-newrelic` module creates:

- one user-assigned managed identity
- one federated credential bound to the New Relic service account
- one least-privilege Key Vault Secrets User grant on the cluster-specific Key Vault

## GitHub Actions OIDC

The workflows assume pre-created GitHub OIDC identities. This repository does not bootstrap those identities because doing so safely still requires an initial privileged path.

Recommended external grants for plan-only CI:

- `Reader` on the target environment resource group or subscription scope used for planning
- `Storage Blob Data Contributor` on the Terraform state storage account scope

The required federated credential trust must be configured in Microsoft Entra for each GitHub environment.
