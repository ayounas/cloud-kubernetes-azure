# Azure Kubernetes Platform Foundation

This repository implements the Azure cloud implementation layer for a multi-cloud Kubernetes platform. It is Azure-first in v1, but the code is intentionally structured so the application contract layer and platform profile layer stay outside this repository.

## Design goals

- Native-first Azure services and AKS capabilities
- Reusable Terraform modules with environment roots
- Secure by default with least-privilege RBAC
- Clear separation between shared Azure resources, cluster foundation, and in-cluster add-ons
- Plan-only CI using GitHub Actions and Azure OIDC

## Repository layout

```text
.
├── .github/workflows
├── docs
├── environments
│   ├── nonprod-central-it
│   │   ├── foundation
│   │   └── cluster-addons
│   └── prod-central-it
│       ├── foundation
│       └── cluster-addons
├── modules
│   ├── acr
│   ├── aks-cluster
│   ├── aks-nodepool
│   ├── dns
│   ├── key-vault-integration
│   ├── managed-identity
│   ├── monitoring-newrelic
│   ├── naming
│   ├── network-integration
│   └── role-assignments
└── shared
    ├── acr
    ├── bootstrap-state
    └── dns
```

## State model

Each Terraform root uses the Azure Storage backend. Backends are defined as partial configuration so that real values can be injected during `terraform init` locally or from GitHub Actions. A dedicated shared root provisions the backend storage account and blob container.

## Root split

Each environment is split into two Terraform roots:

- `foundation`: Azure resources required to stand up the cluster and surrounding Azure services
- `cluster-addons`: in-cluster Kubernetes and Helm resources that depend on a reachable cluster API

This split avoids the common failure mode where the Kubernetes and Helm providers are asked to plan against a cluster that does not exist yet.

## Native Azure choices in v1

- AKS with public API endpoint plus authorized IP ranges
- AKS-managed Microsoft Entra ID integration with Azure RBAC for Kubernetes
- Azure CNI Overlay powered by Cilium
- AKS Application Routing add-on with Azure DNS integration
- Per-cluster Azure Key Vault with RBAC authorization and purge protection
- Shared Azure Container Registry in the shared IT services subscription
- Microsoft Entra Workload Identity for pod-to-Azure authentication
- Azure Disk CSI, Azure Files CSI, and snapshot controller enabled through AKS

## Key assumptions

- Region is `uksouth`
- A vWAN-connected network and central outbound firewall already exist
- The Azure cloud implementation layer can consume existing subnet IDs, route table IDs, DNS zone IDs, and firewall egress IPs from environment configuration
- Defender for Cloud already exists and is not recreated here
- GitHub Actions uses OIDC rather than stored Azure credentials

## Important Azure limitations to carry in review

- AKS Application Routing with NGINX has a published retirement path and should be treated as a managed v1 choice, not a forever abstraction
- Application Routing supports up to five Azure DNS zones per cluster
- All attached public DNS zones must be in one resource group, and all attached private zones must be in one resource group
- Azure CNI powered by Cilium is Linux-only
- API server authorized IP ranges have platform limits that should be watched as the access model evolves

## What is intentionally deferred in v1

- Hub or vWAN creation
- Private AKS clusters
- Service mesh
- Third-party ingress controllers
- Third-party secret operators
- Terraform apply in CI

See the files under `docs/` for the security model, role assignment rationale, CI bootstrap requirements, and networking assumptions.
