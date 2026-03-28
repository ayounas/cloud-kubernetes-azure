# Networking assumptions

## Baseline

- Region is `uksouth`
- Enterprise connectivity uses a vWAN hub model
- Central outbound firewall already exists
- This repository consumes enterprise subnet, route, DNS, and DNS zone inputs rather than creating the vWAN topology

## AKS network model

The cluster defaults to Azure CNI Overlay powered by Cilium because it is the cleanest native fit for this phase:

- consistent AKS-native operations
- reduced pressure on enterprise IP space
- native network policy support without extra components

The environment roots keep these values configurable:

- node subnet ID or subnet creation inputs
- pod CIDR
- service CIDR
- DNS service IP
- outbound type
- DNS server references
- firewall egress IP references

When the AKS subnet is created by this repository, `Microsoft.KeyVault` is enabled as a default service endpoint to support a tighter Key Vault ACL posture.

## Ingress

The design uses AKS Application Routing. Public and private Azure DNS zones can be mixed through inputs, but Azure still enforces these constraints:

- up to five attached Azure DNS zones per cluster
- all public zones in one resource group
- all private zones in one resource group

## Outbound routing

The foundation roots default AKS outbound type to `userDefinedRouting` to align with the central firewall assumption. The repository does not create NAT Gateway resources in v1.
