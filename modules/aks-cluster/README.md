# AKS cluster module

Creates a production-oriented AKS cluster with these v1 defaults:

- public API endpoint with authorized IP ranges
- AKS-managed Microsoft Entra integration
- Azure RBAC for Kubernetes enabled
- local accounts disabled
- OIDC issuer and Workload Identity enabled
- Azure CNI Overlay powered by Cilium
- native Key Vault Secrets Provider enabled
- native Application Routing add-on supported through module inputs
- Azure Disk and Azure Files CSI drivers enabled

The module does not create extra user node pools. Those are handled by the sibling `aks-nodepool` module so future clusters can expand without reshaping the cluster contract.
