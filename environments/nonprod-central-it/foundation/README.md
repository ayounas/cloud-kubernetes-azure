# nonprod-central-it foundation

Creates the Azure foundation for the non-production central IT AKS cluster:

- resource group
- AKS cluster and primary user pool
- cluster-specific Key Vault
- DNS integration inputs for Application Routing
- kubelet access to the shared ACR
- Azure-side New Relic workload identity prerequisites
