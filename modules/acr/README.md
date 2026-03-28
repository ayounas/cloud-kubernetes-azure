# ACR module

Creates a native Azure Container Registry with secure defaults:

- admin user disabled
- anonymous pull disabled
- Premium SKU by default

This module does not create pull permissions. Kubelet `AcrPull` assignments are created in the environment roots so the scope and rationale stay explicit next to each cluster.
