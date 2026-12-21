# Divorce Search shared infrastructure

The CFT infrastructure pipeline supplies the target environment. For each target, Terraform provisions the shared `divsearch-<environment>` Key Vault and Application Insights resource, plus the `divsearch-<environment>-mi` managed identity with access to read the vault. The Case API and frontend use the same `app-insights-connection-string` vault entry.

## Deployment dependencies

1. Onboard this repository to CFT Jenkins before running an environment plan. The pipeline supplies the subscription, backend and standard resource tags.
2. Provision the shared infrastructure before the [frontend infrastructure](https://github.com/hmcts/divsearch-frontend/tree/master/infrastructure). The frontend Terraform provisions Azure Managed Redis and writes its connection settings into the shared vault.
3. Populate the remaining application and CCD importer credentials in the vault, including a frontend session signing secret of at least 32 characters. The application charts specify their required secret names.
4. Follow the [CFT Flux workload identity setup](https://github.com/hmcts/cnp-flux-config/blob/master/docs/app-deployment-v2.md#workload-identity) for the `divsearch` service account. The Flux helper looks up the identity client ID in Azure. Preview reuses the AAT vault and identity.

## Validate locally

Use the Terraform version in `.terraform-version`.

```sh
terraform fmt -check
terraform init -backend=false
terraform validate
```
