# Terraform state bootstrap

**Owner:** Member 1 — Cloud Architect, with IAM coordination from Member 3.

This independent root configuration is reserved for the team's Terraform state
storage. It currently contains no resources and no configured backend.

Terraform state can contain secrets. The future implementation must define
restricted access, encryption, versioning, state locking, and recovery procedures.
State infrastructure must have a separate lifecycle from the application stack
configured at the repository root.

TODO: Agree on the AWS account, region, state bucket, and access model.
TODO: Document the initial local-state bootstrap and subsequent migration to the
approved remote backend. Keep the bootstrap state separate from application
state, and preserve access to it if the application stack is removed.

No deployment or state migration is part of this scaffold.
