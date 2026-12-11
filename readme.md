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
