# Development environment

**Owner:** Member 1 — Cloud Architect; each module stays with its assigned owner.

This is the future deployment root for the integrated development stack. It is
currently empty: no provider, backend, module calls, resources, or data sources
are configured.

TODO: Agree on account, region, project name, tags, and module contracts.
TODO: Configure the provider and remote state after the bootstrap design is ready.
TODO: Connect modules through explicit inputs and outputs.

Use variables here for environment values. Keep reusable behavior in
`modules/`. Do not copy resource definitions from modules into this root.
Add non-sensitive sample variable values only after the input contract exists.

Local checks from the repository root:

```sh
terraform -chdir=environments/dev init -backend=false -input=false
terraform -chdir=environments/dev validate
```

Future backend configuration must use a distinct state key for this environment.
Do not place AWS credentials in Terraform files or backend settings.
