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
