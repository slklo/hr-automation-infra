# Architecture and integration

This document describes intended boundaries. It does not describe deployed
infrastructure. Every component below remains a TODO.

## Repository layers

1. `bootstrap/terraform-state` will establish shared Terraform state storage.
   It has a separate state and lifecycle from application infrastructure.
2. `modules/` will hold reusable capabilities with explicit inputs and outputs.
3. The repository root (`.`) is the Terraform root module for the single AWS test
   deployment. All of its Terraform configuration belongs in `main.tf`. It holds
   only the version requirement and TODOs until the architect integrates modules.
   Future module sources will use `./modules/<name>` paths.
4. `kubernetes/` will hold application manifests used after the cluster is ready.
5. `mock-app/` will provide small applications for integration exercises.
6. `examples/` will demonstrate individual modules separately from the deployment.

Frontend assets, HR documents, and Terraform state have different purposes and
ownership. Keep their future storage designs and access policies separate.

Each member develops and validates their assigned modules independently. Once
implementations and interfaces are ready, the architect adds provider and backend
configuration, inputs, outputs, and module calls to root `main.tf`. Reusable
modules keep their existing internal file structure. Bootstrap and examples
retain their separate purposes; they are not additional deployment environments.

## Planned application path

The frontend delivery module will serve static assets through CloudFront and
Origin Access Control. DNS and certificate settings will come from the DNS owner.
The frontend will call a backend deployed in EKS through the agreed ingress path.

The backend will use PostgreSQL for structured data, document storage for HR
files, and SQS for asynchronous tasks. Workers will consume queued tasks and
handle failures through the agreed dead-letter queue policy. CloudWatch and SNS
will provide the agreed observability and notifications.

Networking will define connectivity and security groups. IAM will define service
and workload permissions. ECR will hold backend and worker images. The cloud
architect will coordinate deployment and integration.

## Proposed module handoffs

These are discussion topics, not implemented Terraform variable or output names.

| Producer | Consumer | Contract to agree |
| --- | --- | --- |
| networking | eks, database, application integration | VPC, subnet identifiers, and security group responsibilities |
| eks and IAM owners | backend and worker deployment | Cluster identity, access method, and workload role bindings |
| iam | workloads and AWS service modules | Role identifiers, trust relationships, and least-privilege access |
| dns | frontend and ingress | Domain names, records, certificate identifiers, and certificate regions |
| ecr | image publishing and Kubernetes deployments | Repository URLs and image naming |
| database | backend deployment | Connection endpoint, database name, and secret reference |
| storage | backend and workers | Document bucket identifier and access expectations |
| messaging | backend, workers, monitoring | Queue URLs, queue identifiers, DLQ policy, and alarm inputs |
| service owners | monitoring | Log sources, metrics, thresholds, and notification destinations |

Avoid circular dependencies: agree on who creates security rules and role
bindings before connecting modules. The root `main.tf` should pass explicit
values between modules. Kubernetes rollout follows infrastructure readiness;
do not add deployment orchestration to this scaffold.

## Open decisions

- TODO (Member 1 with all owners): choose account, region, naming, tags, and a
  consistent AWS provider version.
- TODO (Member 1 with Member 3): define remote state storage, locking, access,
  recovery, and distinct state keys for bootstrap and the application deployment.
- TODO (Member 3 with Member 1): define address ranges, subnet layout, traffic
  rules, and the application's public entry point.
- TODO (Member 2 with Member 3): define frontend domain, certificate region,
  Origin Access Control policy ownership, and frontend publishing process.
- TODO (Member 4 with Member 1): define message schema, retries, DLQ handling,
  log retention, and alarm thresholds.
- TODO (Member 1): define application configuration, secret delivery, image
  publishing, and Kubernetes deployment order.
- TODO (All members): add a short decision record here for each agreed contract.
