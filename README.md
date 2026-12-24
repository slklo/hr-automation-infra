# HR Automation Infrastructure

Terraform repository scaffold for an AWS-based university Cloud & Distributed
Systems project with a single AWS test deployment. The repository root is the
Terraform root module, with all root configuration in `main.tf`. Reusable
modules, state bootstrap, examples, Kubernetes manifests, and mock applications
live in their own directories.

**Status:** structure and documentation only. No AWS resources, data sources,
providers, remote backends, application code, or Kubernetes workloads are
implemented. Local validation requires no AWS credentials.

## Team ownership

| Member | Role | Owned areas |
| --- | --- | --- |
| 1 | Cloud Architect | Architecture, Terraform coordination, state bootstrap, EKS, Kubernetes, ECR, RDS PostgreSQL, document storage, backend and worker deployment, infrastructure integration |
| 2 | Frontend Infrastructure | Frontend S3 hosting, CloudFront, Origin Access Control, frontend deployment |
| 3 | Networking and Security | VPC, subnets, route tables, security groups, IAM, Route 53, ACM |
| 4 | Messaging and Monitoring | SQS, DLQ, CloudWatch, SNS |

Each member develops and tests their assigned modules independently. The
architect will integrate completed modules through the root `main.tf` after
the team agrees on their interfaces.

## Repository structure

```text
.
├── main.tf                 # Single deployment root; integration comes later
├── bootstrap/
│   └── terraform-state/    # Independent state-storage root
├── modules/                # Reusable Terraform modules
│   ├── frontend/           # Member 2: frontend delivery
│   ├── networking/         # Member 3: network boundaries and connectivity
│   ├── iam/                # Member 3: identity and permissions
│   ├── dns/                # Member 3: DNS and certificates
│   ├── messaging/          # Member 4: queues and DLQs
│   ├── monitoring/         # Member 4: logs, alarms, and notifications
│   ├── eks/                # Member 1: Kubernetes infrastructure
│   ├── ecr/                # Member 1: container repositories
│   ├── database/           # Member 1: PostgreSQL
│   └── storage/            # Member 1: HR document storage
├── examples/               # Standalone local module usage examples
│   ├── frontend/
│   ├── networking/
│   ├── iam/
│   ├── dns/
│   ├── messaging/
│   └── monitoring/
├── kubernetes/             # Future application deployment manifests
│   ├── backend/
│   ├── workers/
│   └── ingress/
├── mock-app/               # Future small integration applications
│   ├── frontend/
│   ├── backend/
│   └── worker/
├── scripts/                # Future local development helpers
├── docs/                   # Architecture and integration decisions
├── .github/
│   └── workflows/          # Future CI workflows
├── README.md
├── CONTRIBUTING.md
├── .gitignore
├── .editorconfig
└── Makefile
```

Every reusable module contains `main.tf`, `variables.tf`, `outputs.tf`,
`versions.tf`, and `README.md`. State bootstrap and the six examples retain this
layout. The repository root uses only `main.tf` for Terraform configuration.
Other leaf directories contain documentation so Git can record them; Git does
not track empty directories.

## Deployment root

Run deployment commands from the repository root. Its `main.tf` currently holds
only the Terraform version requirement and integration TODOs. The architect will
later add the deployment's provider settings, backend, inputs, outputs, and
module calls to this file, using paths such as `./modules/networking`.

TODO: Agree on account, region, project name, tags, and module contracts.
TODO: Configure the provider and remote state after the bootstrap design is ready.
TODO: Connect modules through explicit inputs and outputs.

Keep reusable behavior in `modules/` and deployment configuration in root `main.tf`.
Add non-sensitive sample variable values only after the input contract exists.
Keep bootstrap state separate from application state. Do not place AWS
credentials in Terraform files or backend settings.

## Directory guide

| Directory | Purpose |
| --- | --- |
| `.` | Single test deployment root; `main.tf` will hold provider settings, backend configuration, inputs, outputs, and module integration. |
| `bootstrap/terraform-state` | Separate root reserved for creating and maintaining shared Terraform state storage. |
| `modules/frontend` | Reusable frontend S3, CloudFront, and Origin Access Control interface. |
| `modules/networking` | Reusable VPC, subnet, routing, and security group interface. |
| `modules/iam` | Reusable IAM role and policy interface. |
| `modules/dns` | Reusable Route 53 and ACM interface. |
| `modules/messaging` | Reusable SQS and dead-letter queue interface. |
| `modules/monitoring` | Reusable CloudWatch and SNS interface. |
| `modules/eks` | Reusable EKS cluster and compute interface. |
| `modules/ecr` | Reusable container image repository interface. |
| `modules/database` | Reusable RDS PostgreSQL interface. |
| `modules/storage` | Reusable HR document storage interface, separate from frontend assets and Terraform state. |
| `examples/frontend` | Minimal local reference to the frontend module for Member 2. |
| `examples/networking` | Minimal local reference to the networking module for Member 3. |
| `examples/iam` | Minimal local reference to the IAM module for Member 3. |
| `examples/dns` | Minimal local reference to the DNS module for Member 3. |
| `examples/messaging` | Minimal local reference to the messaging module for Member 4. |
| `examples/monitoring` | Minimal local reference to the monitoring module for Member 4. |
| `kubernetes/backend` | Future backend deployment and service manifests. |
| `kubernetes/workers` | Future asynchronous worker deployment manifests. |
| `kubernetes/ingress` | Future ingress routing and controller integration configuration. |
| `mock-app/frontend` | Future minimal frontend for testing delivery and API integration. |
| `mock-app/backend` | Future minimal API for testing database, storage, and messaging connections. |
| `mock-app/worker` | Future queue consumer for testing asynchronous processing. |
| `scripts` | Future documented helper scripts for repeatable local tasks. |
| `docs` | Architecture, interface agreements, and decision documentation. |
| `.github/workflows` | Future GitHub Actions validation workflows; none are enabled yet. |

## Local checks

Install Terraform `>= 1.10.0, < 2.0.0` and GNU Make, then run:

```sh
make help
make fmt-check
make validate
```

To validate only the deployment root:

```sh
terraform init -backend=false -input=false
terraform validate
```

Members can validate their own modules independently, for example:

```sh
terraform -chdir=modules/frontend init -backend=false -input=false
terraform -chdir=modules/frontend validate
```

Use the corresponding `examples/` configuration to check a module's sample
inputs and outputs once its interface is implemented.

`make validate` checks the repository root, state bootstrap, every reusable
module, and every example. It initializes each configuration with its backend
disabled, then validates it. The current configurations have no external
dependencies. This creates ignored local `.terraform/` directories only. There
are no apply or destroy targets.

When AWS providers are introduced, initialization will need provider downloads;
validation must still remain independent of live AWS infrastructure. Commit
root configuration dependency lock files once provider versions are selected.

Read [CONTRIBUTING.md](CONTRIBUTING.md) for naming and ownership rules, and
[docs/architecture.md](docs/architecture.md) for the planned integration.
