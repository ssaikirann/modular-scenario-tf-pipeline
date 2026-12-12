Steps 

1. VNet
2. Subnet
3. NSG and NSG Association
4. Public IP Address and NIC
5. SSH Public and Private Keys generate and store in Key Vault
6. VM Provisioning
7. Custom script (AAD SSH Login) Provisioning
8. Entra-RBAC Configuration
9. Bastion Host Configuration





cd ~/practice/terraform/azrm-azapi/modular_tf/test

# 1. Initialize Go module and download Terratest + Azure SDK dependencies
go mod init modular_tf_test
go mod tidy

# 2. Authenticate with Azure (if not already logged in via az login)
export ARM_SUBSCRIPTION_ID="e2ce07b9-11b4-4c6f-a2ec-9e1511fb7ea5"

# 3. Run the test (set timeout to 30m since Azure resource creation/deletion takes several minutes)
go test -v -timeout 30m



#Github Pipeline Requirements
1. Configure the .github/workflows/terraform.yml
2. Load the variables-Client ID, Tenant ID, Subscription ID
3. Login with OIDC
Passwordless Authentication (GitHub OIDC → Azure)
Configured OIDC Login: Replaced static client secrets with short-lived OpenID Connect (OIDC) tokens (permissions: id-token: write, ARM_USE_OIDC: "true", and azure/login@v2), authenticated via federated credentials scoped to your dev environment.
Enabled Entra ID Backend Auth: Updated terraform init with -backend-config="use_oidc=true" and -backend-config="use_azuread_auth=true" so Terraform authenticates to the remote state storage account (st0qfdjp) via Entra ID instead of storage access keys.
az ad app federated-credential create \
  --id "YOUR_CLIENTID" \
  --parameters '{
    "name": "github-actions-dev",
    "issuer": "https://token.actions.githubusercontent.com",
    "subject": "repo:ssaikirann@66417656/modular-scenario-tf-pipeline@1492745735:environment:dev",
    "description": "GitHub Actions OIDC for dev environment",
    "audiences": [
      "api://AzureADTokenExchange"
    ]
  }'

4. Assign Storage Blob Data Contributor to Your Service Principal
# 1. Get the Object ID of your GitHub Actions App Registration's Service Principal
SP_OBJECT_ID=$(az ad sp show --id "<YOUR_AZURE_CLIENT_ID>" --query id -o tsv)

# 2. Get the Resource ID of your Terraform state Storage Account
SA_ID=$(az storage account show \
  --name "<YOUR_TFSTATE_SA>" \
  --resource-group "<YOUR_TFSTATE_RG>" \
  --query id -o tsv)

# 3. Assign the "Storage Blob Data Contributor" role on the Storage Account
az role assignment create \
  --assignee-object-id "$SP_OBJECT_ID" \
  --assignee-principal-type ServicePrincipal \
  --role "Storage Blob Data Contributor" \
  --scope "$SA_ID"


5. Automated Non-Interactive plan and apply
Eliminated Interactive Hangs: Added -input=false to both terraform plan and terraform apply so the runner never stalls waiting for stdin.
Fixed Variable File Path: Pointed -var-file to the exact path in your repository (environment/dev.terraform.tfvars) and saved the plan artifact (-out=tfplan) so terraform apply executes the exact planned changes on main.

6. Resolved Microsoft Graph / Entra ID Permissions
Authorized Directory Operations: Resolved the 403 Authorization_RequestDenied error in module.entra_ssh_rbac by granting the Service Principal Microsoft Graph permissions (User.Read.All and Group.ReadWrite.All with admin consent) so it can look up Entra ID users and create the remote-access-users security group during deployment.

7. Assign Both Roles via Azure CLI
SP_OBJECT_ID="0438364b-4c21-4f77-a376-8bf8a95f3913"
SUBSCRIPTION_ID=$(az account show --query id -o tsv)

# 1. Grant "Role Based Access Control Administrator" (or "User Access Administrator") on the subscription
#    so Terraform can assign "Virtual Machine User Login" on the VM
az role assignment create \
  --assignee-object-id "$SP_OBJECT_ID" \
  --assignee-principal-type ServicePrincipal \
  --role "Role Based Access Control Administrator" \
  --scope "/subscriptions/$SUBSCRIPTION_ID"

# 2. Grant "Key Vault Secrets Officer" on kv-myapp-dev-ztpkhd
#    so Terraform can read/create/update ssh-private-key and ssh-public-key
KV_ID=$(az keyvault show \
  --name "kv-myapp-dev-ztpkhd" \
  --resource-group "rg-myapp-dev-ztpkhd" \
  --query id -o tsv)

az role assignment create \
  --assignee-object-id "$SP_OBJECT_ID" \
  --assignee-principal-type ServicePrincipal \
  --role "Key Vault Secrets Officer" \
  --scope "$KV_ID"
