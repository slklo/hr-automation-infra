# ecr module

**Owner:** Member 1 — Cloud Architect

**Purpose:** Container image repositories for the backend and workers.

This is an empty reusable module scaffold. It contains no AWS resources, data
sources, provider configuration, or backend configuration.

## Files

- `main.tf`: future resources and module logic.
- `variables.tf`: future typed input contract.
- `outputs.tf`: future output contract.
- `versions.tf`: Terraform version requirement; provider requirements are deferred.

## Planned work

- TODO: Agree on repository names, image tagging, scanning, and lifecycle requirements before implementation.
- TODO: Document required inputs, optional inputs, outputs, and dependencies when
  the owner implements the module.
- TODO: Add resource-specific validation alongside the implementation.

Deployment values belong in the repository root (`.`). Configure providers and
state in the calling root configuration, not inside this module.
