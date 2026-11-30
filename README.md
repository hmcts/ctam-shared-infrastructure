# CTAM Shared Infrastructure

A repo to set up the shared resources for the CTAM components, such as key vaults.

## Resources

Per environment (`var.env`):

- Resource group `ctam-<env>`
- Key vault `ctam-<env>` (via [cnp-module-key-vault](https://github.com/hmcts/cnp-module-key-vault)), with:
  - Jenkins managed identity access
  - A `ctam-<env>-mi` managed identity (`create_managed_identity = true`)
  - Access for the `DTS CTAM dev` Azure AD group
