# NextOps Azure Infrastructure

Terraform configuration for Azure development, QA, and production environments.

## Azure DevOps deployment pipeline

The repository-root `azure-pipelines.yml` is manual-only. Choose `dev`, `qa`, or
`prod` when running it. Its stages are Scan, Init, Plan, and Apply. Scan runs
Checkov, KICS, Trivy IaC/secret scanning, TFLint, and Terraform formatting.
Init initializes and validates the selected environment; Plan checks the plan
with Conftest and publishes it for Apply.
TFLint errors fail the run; existing warnings remain visible in its output.

The pipeline uses Microsoft-hosted agents, which start with a clean workspace
for each stage. Plan and Apply therefore initialize the selected backend again
before using the saved plan.

Before the first run:

1. The pipeline is configured to use the Azure Resource Manager service
   connection `vistaraTechnologies/Nextops`. Grant it permission to deploy to the selected subscription and
   `Storage Blob Data Contributor` access to the Terraform state containers.
   The pipeline supports service-principal secret and workload-identity
   federation service connections.
2. Create the Azure DevOps Library variable group `nextops-terraform-secrets`.
   Add a secret variable named `terraformAdminPassword` whose value is an HCL
   object, for example `{"nextops":"<strong-password>"}`. Authorize the pipeline
   to use this group. Do not put credentials in `terraform.tfvars`.
3. Create Azure DevOps Environments named `dev`, `qa`, and `prod`. Configure
   required approvals/checks on the environments, especially `prod`. The apply
   stage uses the selected environment, so its approvals run after the plan.
4. Restrict access to pipeline runs and artifacts. The saved Terraform plan
   artifact can contain sensitive values and is retained according to the
   Azure DevOps pipeline-retention settings.

The pipeline pins its Terraform, scanner, and linter versions. Trivy is used
instead of the standalone tfsec project, which has been incorporated into
Trivy. Conftest applies the policy in `policies/terraform.rego` to the generated
plan and rejects public SSH ingress.

The passwords previously stored in environment tfvars have been removed from
the working tree. If those values were ever used, rotate them: removing a value
from the current files does not remove it from Git history.

## Local Terraform use

Run Terraform from the chosen environment directory. Authenticate to Azure
first and supply `TF_VAR_admin_password` as an object keyed by VM name:

```powershell
$env:TF_VAR_admin_password = '{"nextops":"<strong-password>"}'
terraform -chdir=./environments/dev init
terraform -chdir=./environments/dev validate
terraform -chdir=./environments/dev plan
```

Replace `dev` with `qa` or `prod` as needed. Review plans before applying.
