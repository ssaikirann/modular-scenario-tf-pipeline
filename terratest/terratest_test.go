package test

import (
	"os"
	"strings"
	"testing"

	"github.com/gruntwork-io/terratest/modules/azure"
	"github.com/gruntwork-io/terratest/modules/random"
	"github.com/gruntwork-io/terratest/modules/terraform"
	"github.com/stretchr/testify/assert"
)

func TestModularAzureInfra(t *testing.T) {
	t.Parallel()

	subID := os.Getenv("ARM_SUBSCRIPTION_ID")
	if subID == "" {
		subID = "e2ce07b9-11b4-4c6f-a2ec-9e1511fb7ea5"
	}

	uniqueID := strings.ToLower(random.UniqueId())

	opts := terraform.WithDefaultRetryableErrors(t, &terraform.Options{
		TerraformDir: "../",
		Reconfigure:  true,
		VarFiles: []string{
			"terratest/dev.terratest.tfvars",
		},
		BackendConfig: map[string]interface{}{
			"resource_group_name":  "rg-myapp-dev-0qfdjp",
			"storage_account_name": "st0qfdjp",
			"container_name":       "tfstate",
			"key":                  "terratest-" + uniqueID + ".terraform.tfstate",
		},
	})

	defer terraform.Destroy(t, opts)
	terraform.InitAndApply(t, opts)

	rgName := terraform.Output(t, opts, "resource_group_name")
	vnetName := terraform.Output(t, opts, "vnet_name")

	assert.True(t, azure.ResourceGroupExists(t, rgName, subID))
	assert.True(t, azure.VirtualNetworkExists(t, vnetName, rgName, subID))
}
