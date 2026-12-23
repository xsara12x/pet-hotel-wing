# Drift Report — Flying Butterfly Wing

- **Remote state:** `wing.tfstate` in Azure Storage (`rg-tfstate`, container `tfstate`) with state locking verified.
- **Detected drift (`exit code: 2`):**
  - Storage account `https_only` set to `false` (remediated back to `true` via Terraform).
  - Resource group `rg-flying-butterfly` tagged with `cleaned_by=sara` (accepted in `main.tf`).
  - Manual resource group `rg-flying-butterfly-shed` created outside Terraform (imported via `import.tf` as `azurerm_resource_group.shed`).
- **Verification (`exit code: 0`):** `./drift-check.sh` reported no drift after `terraform apply`.
