# GitHub Actions workflows

**Owner:** Member 1 — Cloud Architect, coordinating with all members

**Purpose:** Future automated formatting and Terraform validation workflows.

This directory is a documentation placeholder. No implementation is included.

TODO: Agree on CI checks, permissions, and tool versions before adding workflow YAML. Keep validation independent of deployment and AWS credentials.

Future CI should run `make fmt-check` and `make validate` from the repository
root. The Makefile includes the deployment root, bootstrap, modules, and examples.
The deployment root uses a single `main.tf`; reusable modules retain their
existing file structure and can be validated independently.
