#!/usr/bin/env bash
set -euo pipefail

# Configuration
SUBSCRIPTION_ID="${SUBSCRIPTION_ID:-e2ce07b9-11b4-4c6f-a2ec-9e1511fb7ea5}"
VAULT_NAME="${VAULT_NAME:-kv-myapp-dev-ztpkhd}"
SECRET_NAME="${SECRET_NAME:-ssh-private-key}"
VM_USER="${VM_USER:-azureuser}"
VM_HOST="${VM_HOST:-20.228.130.226}"
SSH_PORT="${SSH_PORT:-22}"
FORCE_AZ_LOGIN="${FORCE_AZ_LOGIN:-false}"

for cmd in az ssh ssh-agent ssh-add; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "Error: '$cmd' is required but not installed." >&2
    exit 1
  fi
done

# Step 1: Log in to Azure (and Key Vault via Azure CLI session)
if [[ "$FORCE_AZ_LOGIN" == "true" ]] || ! az account show >/dev/null 2>&1; then
  echo "Logging in to Azure..."
  az login >/dev/null
fi

if [[ -n "$SUBSCRIPTION_ID" ]]; then
  echo "Selecting Azure subscription: $SUBSCRIPTION_ID"
  az account set --subscription "$SUBSCRIPTION_ID"
fi

# Start a temporary ssh-agent and ensure cleanup when the script exits
eval "$(ssh-agent -s)" >/dev/null

cleanup() {
  ssh-add -D >/dev/null 2>&1 || true
  eval "$(ssh-agent -k)" >/dev/null 2>&1 || true
}
trap cleanup EXIT

# Step 2: Fetch the SSH private key secret from Azure Key Vault
echo "Retrieving secret '$SECRET_NAME' from Key Vault '$VAULT_NAME'..."
PRIVATE_KEY="$(az keyvault secret show \
  --vault-name "$VAULT_NAME" \
  --name "$SECRET_NAME" \
  --query "value" -o tsv)"

if [[ -z "$PRIVATE_KEY" ]]; then
  echo "Error: Secret '$SECRET_NAME' in Key Vault '$VAULT_NAME' is empty or could not be retrieved." >&2
  exit 1
fi

# Load the key into ssh-agent memory from stdin instead of saving a key file to disk
printf '%s\n' "$PRIVATE_KEY" | ssh-add - >/dev/null
unset PRIVATE_KEY

# Step 3: Connect to the Linux VM over SSH
echo "Logging in to ${VM_USER}@${VM_HOST}:${SSH_PORT}..."
ssh -p "$SSH_PORT" "${VM_USER}@${VM_HOST}" "$@"
