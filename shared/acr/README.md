# Shared ACR root

Creates the shared Azure Container Registry used by both v1 AKS clusters. Pull permissions are deliberately not assigned here because those grants are cluster-specific and are applied in each environment foundation root.
