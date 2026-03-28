# Shared backend bootstrap

This root bootstraps the Azure Storage backend used by the other Terraform roots.

## Important note

This root cannot use the Azure Storage backend on its first run because it creates that backend. Run it once with local state, then migrate or reinitialize the other roots against the created storage account and container.

## Security defaults

- shared access keys disabled
- TLS 1.2 minimum
- public blob access disabled
- blob versioning enabled
- infrastructure encryption enabled
