# Scalable Cloud-Native Web Platform

A production-ready Azure-based architecture for a secure, scalable web platform using Front Door, Linux App Service, Azure SQL, and Blob Storage.

## Architecture Overview

Global Users
  -> Azure Front Door
  -> Azure App Service (Linux, managed identity)
  -> Azure SQL Database
  -> Azure Blob Storage

## Core Components

- Azure Front Door for global routing, HTTPS termination, and optimized edge delivery
- Azure App Service (Linux) with Node.js 20 runtime and system-assigned managed identity
- Azure SQL Database for relational data persistence
- Azure Storage Account with private blob container for static assets and uploads
- Terraform modules for reusable infrastructure deployment
- GitHub Actions pipelines for infrastructure and app deployment automation

## Repository Structure

```text
azure-scalable-web-platform/
├── .github/
│   └── workflows/
│       ├── terraform-deploy.yml
│       └── app-deploy.yml
├── terraform/
│   ├── modules/
│   │   ├── resource_group/
│   │   ├── app_service/
│   │   ├── azure_sql/
│   │   ├── storage/
│   │   └── front_door/
│   └── environments/
│       └── prod/
│           ├── backend.tf
│           ├── main.tf
│           ├── variables.tf
│           ├── outputs.tf
│           └── terraform.tfvars
├── .gitignore
├── README.md
└── LICENSE (optional)
```

## Prerequisites

- Azure subscription with permission to create resource groups, App Service, SQL, Storage, and Front Door resources
- Terraform v1.8.0 or later
- GitHub repository secrets for Azure OIDC authentication:
  - AZURE_CLIENT_ID
  - AZURE_TENANT_ID
  - AZURE_SUBSCRIPTION_ID

## Terraform Deployment

1. Navigate to the production environment directory:

```bash
cd terraform/environments/prod
```

2. Initialize the backend and provider:

```bash
terraform init
```

3. Review the plan:

```bash
terraform plan
```

4. Apply the infrastructure:

```bash
terraform apply
```

## GitHub Actions

### Infrastructure Pipeline

The workflow in `.github/workflows/terraform-deploy.yml` runs on pushes to `main` when Terraform files change, authenticates with Azure using OIDC, plans, and applies the infrastructure if deployment is triggered from the main branch.

### Application Pipeline

The workflow in `.github/workflows/app-deploy.yml` builds and deploys the application to Azure App Service when code changes are pushed to the default branch.

## Security Notes

- Use Azure Key Vault or GitHub encrypted secrets for production credentials rather than committing secrets to source control.
- Enable managed identity, role-based access control, and least-privilege access patterns for runtime services.
- Keep TLS minimum version enforced on all services.
- Restrict database and storage access using Azure networking and RBAC best practices.

## Production Hardening Recommendations

- Add Azure Key Vault integration for SQL credentials and app settings
- Add private networking and VNet integration where appropriate
- Introduce WAF policies, monitoring, and logging via Azure Monitor / Log Analytics
- Configure auto-scaling and health probes for the web application
- Integrate CI/CD checks with linting, security scanning, and test validations

## License

This project is intended for educational and reference architecture use.
