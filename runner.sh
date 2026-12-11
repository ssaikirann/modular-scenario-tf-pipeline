#!/usr/bin/env bash
set -euo pipefail

# Set the subscription ID for the Azure environment
export ARM_SUBSCRIPTION_ID="e2ce07b9-11b4-4c6f-a2ec-9e1511fb7ea5"

# Environment configuration files
ENV_DIR="${HOME}/practice/terraform/azrm-azapi/modular_tf/environment"
BACKEND_FILE="${ENV_DIR}/dev.tfbackend"
VAR_FILE="${ENV_DIR}/dev.terraform.tfvars"

if [ ! -f "${BACKEND_FILE}" ]; then
  echo "Error: Backend file not found at ${BACKEND_FILE}" >&2
  exit 1
fi

if [ ! -f "${VAR_FILE}" ]; then
  echo "Error: Variable file not found at ${VAR_FILE}" >&2
  exit 1
fi

SUBCOMMAND="${1:-}"

# Initialize automatically if .terraform doesn't exist yet (unless user is already running init)
if [ ! -d ".terraform" ] && [ "${SUBCOMMAND}" != "init" ]; then
  terraform init -backend-config="${BACKEND_FILE}"
fi

case "${SUBCOMMAND}" in
  init)
    shift
    terraform init -backend-config="${BACKEND_FILE}" "$@"
    ;;
  plan|apply|destroy|refresh|import|console)
    terraform "$@" -var-file="${VAR_FILE}" -out=tfplan
    ;;
  *)
    terraform "$@"
    ;;
esac
