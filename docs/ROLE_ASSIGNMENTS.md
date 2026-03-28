# Role assignment rationale

This file mirrors the RBAC grants created or expected by this repository.

## Terraform-managed grants

### Shared backend bootstrap

- Principal: each explicitly supplied state operator or automation identity
- Role: `Storage Blob Data Contributor`
- Scope: backend storage account
- Why: allows Terraform state operations without enabling shared access keys

### Environment foundation

- Principal: AKS kubelet identity
- Role: `AcrPull`
- Scope: shared ACR resource ID supplied to the environment root
- Why: allows image pulls from the approved shared registry only

- Principal: AKS Application Routing identity
- Role: `DNS Zone Contributor`
- Scope: each attached public Azure DNS zone
- Why: allows the native ingress add-on to manage public ingress records only on the attached public zones

- Principal: AKS Application Routing identity
- Role: `Private DNS Zone Contributor`
- Scope: each attached private Azure DNS zone
- Why: allows the native ingress add-on to manage private ingress records only on the attached private zones

- Principal: AKS Application Routing identity
- Role: `Key Vault Certificate User`
- Scope: cluster-specific Key Vault
- Why: allows the native ingress add-on to read TLS certificates from the dedicated cluster vault

- Principal: New Relic workload identity
- Role: `Key Vault Secrets User`
- Scope: cluster-specific Key Vault
- Why: allows the New Relic workload to read the New Relic bootstrap secrets from the dedicated cluster vault

## External prerequisite grants

### GitHub Actions plan identity

- Principal: GitHub OIDC application or user-assigned managed identity for each GitHub environment
- Role: `Reader`
- Scope: environment resource group or the narrowest scope that still supports plan refresh
- Why: allows plan-only CI to read the current state of Azure resources

- Principal: GitHub OIDC application or user-assigned managed identity for each GitHub environment
- Role: `Storage Blob Data Contributor`
- Scope: Terraform state storage account
- Why: allows CI to read and update the remote state lease metadata safely during `terraform plan`
