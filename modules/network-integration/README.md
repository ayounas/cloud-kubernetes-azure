# Network integration module

This module deliberately avoids creating hub, vWAN, virtual hub, firewall, or NAT resources. It consumes enterprise network inputs and optionally creates the AKS subnet when that subnet is part of this repository's responsibility.

Use this module to keep the AKS implementation reusable across environments while preserving the existing vWAN hub operating model.
