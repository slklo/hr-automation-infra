# Contributing

This repository starts as a scaffold. Implement resources only in a separate,
reviewed contribution within your assigned area.

## Ownership and review

Use the ownership table in [README.md](README.md) to find the responsible member.
Coordinate changes to another member's module with that member. Member 1
coordinates architecture, shared Terraform conventions, and environment wiring.

Before implementing a module, agree on its inputs, outputs, ownership, and
dependencies. Document the contract in its README. Keep changes focused and
avoid editing unrelated files.

## Terraform conventions

- Use lowercase `snake_case` for resource labels, variables, outputs, and locals.
- Keep existing module directory names lowercase.
- Use descriptive labels, such as `document_bucket`; avoid labels such as `this1`.
- Use `main.tf` for resources, `variables.tf` for inputs, `outputs.tf` for
  outputs, and `versions.tf` for Terraform and provider requirements.
- Add descriptions and types to variables, descriptions to outputs, and input
  validation where it expresses a meaningful constraint.
- Keep environment values in deployment roots. Pass dependencies through module
  inputs and outputs instead of hard-coding identifiers.
- Configure providers and backends in root configurations. Reusable modules
  declare provider requirements and receive provider configuration from callers.
- Use English for documentation, names, comments, and meaningful TODOs.
- Agree on AWS resource naming and shared tags before implementing resources.

TODO comments should describe a concrete decision or implementation step and
identify the responsible owner where useful.

## Local workflow

1. Read the relevant module README and [architecture notes](docs/architecture.md).
2. Agree on any contract changes with consumers and owners.
3. Make the smallest change in your assigned area and update its documentation.
4. Run `make fmt`, `make fmt-check`, and `make validate`.
5. Open a pull request describing the behavior, ownership, and checks performed.

The validation target runs initialization with `-backend=false`; it does not
deploy resources. Do not run `terraform apply` or `terraform destroy` as part
of scaffold work or automated validation.

## State, secrets, and generated files

Never commit credentials, private keys, state files, plan files, real variable
files, or local Terraform caches. Use an approved AWS authentication method when
infrastructure implementation starts. Do not hard-code credentials in Terraform,
Kubernetes manifests, application examples, or workflow files.

The ignore rules allow non-sensitive `*.tfvars.example` templates and Terraform
dependency lock files. Commit lock files for root configurations once provider
versions are selected; do not generate or commit one for an empty module.

Git tracks files rather than directories. Keep a useful README in directories
that have no implementation yet. Do not commit generated caches to preserve
directory structure.
