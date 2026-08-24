# Azure Scalable Web Platform

A production-ready reference implementation for deploying a highly available business web application on Azure with decoupled infrastructure and application delivery pipelines.

## Architecture Overview

This repository provisions and deploys a resilient Azure platform made up of:

- **Azure Front Door Standard** for global edge routing, HTTPS redirection, and origin health probing
- **Azure App Service (Linux)** for managed Node.js application hosting with a **system-assigned managed identity**
- **Azure SQL Database** for the relational data tier with configurable firewall controls
- **Azure Storage Account** with a private blob container for durable object storage
- **Terraform + GitHub Actions** pipelines that are separated for infrastructure and application delivery and authenticate to Azure using **OpenID Connect (OIDC)**

## Text Architecture Diagram

```text
Internet Users
      |
      v
Azure Front Door Standard
  - TLS termination
  - Health probes
  - Edge routing
      |
      v
Azure App Service (Linux)
  - Node.js web app
  - System-assigned managed identity
      |                \
      |                 \
      v                  v
Azure SQL Database    Azure Storage Account
  - Secure firewall   - Private blob container
  - Managed service   - Blob Data Contributor role for app identity
```

## Repository Structure

```text
.github/workflows/
  app-deploy.yml
  terraform-deploy.yml
terraform/
  environments/prod/
  modules/
server.js
package.json
test/server.test.js
```

## Enterprise Features

- **Edge security and resiliency**: Front Door provides global entry, HTTPS redirect, and application health-based routing.
- **High availability**: Zone-redundant storage and a premium Linux App Service plan support resilient production hosting.
- **Identity-first access**: The web app uses a system-assigned managed identity, and Terraform assigns storage blob access without embedding credentials.
- **Decoupled CI/CD**: Infrastructure and application delivery are handled by separate GitHub Actions workflows for safer release management.
- **OIDC authentication**: GitHub Actions federates into Azure without storing long-lived deployment secrets.

## Prerequisites

1. An Azure subscription with permissions to create resource groups, App Service, Front Door, SQL, Storage, and role assignments.
2. A Microsoft Entra ID application or user-assigned workload identity configured for GitHub OIDC federation.
3. A remote Azure Storage backend for Terraform state.
4. GitHub repository secrets configured for the workflows:
   - `AZURE_CLIENT_ID`
   - `AZURE_TENANT_ID`
   - `AZURE_SUBSCRIPTION_ID`
   - `TF_BACKEND_RESOURCE_GROUP`
   - `TF_BACKEND_STORAGE_ACCOUNT`
   - `TF_BACKEND_CONTAINER`
   - `TF_BACKEND_KEY`
   - `AZURE_WEBAPP_RESOURCE_GROUP`
   - `AZURE_WEBAPP_NAME`
5. Terraform `>= 1.6.0` and Node.js `>= 20` for local validation.
6. A secure source for the SQL administrator password, such as `TF_VAR_sql_administrator_password`, GitHub Actions secrets, or Azure Key Vault.

## Deployment Workflows

### Infrastructure Pipeline

`.github/workflows/terraform-deploy.yml` runs on pushes to `main` affecting Terraform files and performs:

1. Azure login using OIDC
2. `terraform init` against the Azure Blob backend
3. `terraform fmt -check -recursive`
4. `terraform validate`
5. `terraform plan`
6. `terraform apply`

### Application Pipeline

`.github/workflows/app-deploy.yml` runs on pushes to `main` for application changes and performs:

1. `npm ci`
2. `npm test`
3. `npm run build`
4. ZIP packaging for the runtime artifact
5. Azure login using OIDC
6. Direct deployment to Azure App Service with `az webapp deploy`

The application workflow copies `package.json` and `package-lock.json` into `dist/`, installs production dependencies there, and deploys a self-contained ZIP so the App Service runtime can execute `dist/server.js` without additional package restore steps.

## Local Validation

```bash
npm ci
npm test
npm run build
cd terraform/environments/prod
terraform init -backend=false
terraform validate
```

## Notes

- `terraform/environments/prod/terraform.tfvars` contains **sample values only**. Replace them before real deployment.
- Omit `sql_administrator_login` and `sql_administrator_password` from source-controlled tfvars files and inject them securely at deployment time.
- `sql_public_network_access_enabled` defaults to `false` for a secure-by-default posture. Enable it only if you are intentionally using firewall-restricted public access to Azure SQL.
- The storage module also supports disabling public network access when you introduce private endpoints or service endpoints for blob access.
- The Node.js sample app exposes `/` and `/health`, which aligns with the App Service health probe and Front Door origin health checks.
- The Azure SQL administrator password should be supplied through secure secret management in real environments instead of committing real credentials.
