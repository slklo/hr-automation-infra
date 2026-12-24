# Development scripts

**Owner:** Member 1 — Cloud Architect, coordinating with all members

**Purpose:** Future helper scripts for repeatable local development tasks.

This directory is a documentation placeholder. No implementation is included.

TODO: Add a script only when a repeatable task needs it; document prerequisites, inputs, and side effects here. Current formatting and validation commands live in the root Makefile.

Run `make fmt` and `make validate` from the repository root, which is also the
Terraform root module for the single deployment. All deployment configuration
belongs in the root `main.tf`; members can validate their modules independently
with `terraform -chdir=modules/<name> validate` after local initialization.
