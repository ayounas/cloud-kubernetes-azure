# CI bootstrap

## Authentication model

All workflows use GitHub Actions OIDC with `azure/login`. Do not add `terraform apply` to CI.

## Required GitHub environment secrets

Define these per GitHub environment:

- `AZURE_CLIENT_ID`
- `AZURE_TENANT_ID`
- `AZURE_SUBSCRIPTION_ID`

## Required GitHub environment variables

Define these per GitHub environment:

- `TFSTATE_RESOURCE_GROUP`
- `TFSTATE_STORAGE_ACCOUNT`
- `TFSTATE_CONTAINER`

Additional root-specific JSON variables are expected by the workflows:

- `BOOTSTRAP_STATE_TFVARS_JSON`
- `SHARED_ACR_TFVARS_JSON`
- `SHARED_DNS_TFVARS_JSON`
- `NONPROD_FOUNDATION_TFVARS_JSON`
- `PROD_FOUNDATION_TFVARS_JSON`
- `NONPROD_CLUSTER_ADDONS_TFVARS_JSON`
- `PROD_CLUSTER_ADDONS_TFVARS_JSON`

For the cluster-addons workflow, also define:

- `AKS_RESOURCE_GROUP`
- `AKS_NAME`

Those are used only to decide whether the cluster is reachable enough to run a safe plan.

## kubelogin requirement

The cluster-addons workflow installs `kubelogin` because local AKS accounts are disabled and Terraform must authenticate through Microsoft Entra.
