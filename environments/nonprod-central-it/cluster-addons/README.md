# nonprod-central-it cluster-addons

This root manages Kubernetes and Helm resources that require a reachable AKS API:

- New Relic namespace, workload identity service account, SecretProviderClass, and Helm release
- an ACR-hosted bootstrap job that mounts the SecretProviderClass and triggers Kubernetes Secret sync before Helm installs New Relic
- opinionated platform storage classes and snapshot class

The root expects the corresponding `foundation` state to exist and the cluster to be reachable by `kubelogin`.
