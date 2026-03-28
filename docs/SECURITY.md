# Security assumptions

## Secure defaults implemented in code

- AKS uses managed Microsoft Entra integration and Azure RBAC for Kubernetes.
- Local AKS admin accounts are disabled.
- The AKS API stays public by requirement, but is restricted with authorized IP ranges.
- Workload Identity is enabled and static Azure credentials are not used.
- The cluster-specific Key Vault uses RBAC authorization, soft delete, and purge protection.
- When Key Vault network ACL inputs are provided, the design folds in the central firewall egress IPs so the allow-list reflects the actual outbound path instead of relying on separate manual duplication.
- The shared ACR disables the admin user and anonymous pull.
- Terraform state uses Azure Storage with shared access keys disabled.

## Secret handling

- Sensitive values are not stored in Terraform variables when avoidable.
- The Key Vault module only declares expected secret and certificate names or URIs.
- New Relic license material is expected to be populated into Key Vault outside Terraform.
- The cluster-addons root syncs Key Vault secrets into Kubernetes through the native AKS Key Vault Secrets Provider path.

## Public API rationale

The design keeps the AKS API public because that is an explicit requirement for this phase. The compensating controls are:

- strict authorized IP ranges
- Azure RBAC for Kubernetes
- local accounts disabled
- no private kube-admin credentials exposed from the design

## Deliberate non-goals in v1

- private AKS clusters
- service mesh
- third-party ingress controllers
- third-party secret operators
- custom policy engines
