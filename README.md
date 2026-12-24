# HR Automation Infrastructure

Terraform repository scaffold for an AWS-based university Cloud & Distributed
Systems project. It separates reusable modules, deployment roots, examples,
Kubernetes manifests, and mock applications.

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

Each owner implements their own area in a follow-up change. Interfaces and
cross-module integration are agreed together.

## Repository structure

```text
.
├── bootstrap/
│   └── terraform-state/    # Independent state-storage root
├── environments/
│   └── dev/                # Integrated development root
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

Every module contains `main.tf`, `variables.tf`, `outputs.tf`, `versions.tf`,
and `README.md`. The two deployment roots and six examples use the same file
layout. Other leaf directories contain a README so Git can record them; Git does
not track empty directories.

## Directory guide

| Directory | Purpose |
| --- | --- |
| `bootstrap/terraform-state` | Separate root reserved for creating and maintaining shared Terraform state storage. |
| `environments/dev` | Root that will configure the provider, backend, environment values, and module composition. |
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

`make validate` initializes each configuration with its backend disabled, then
validates it. The current configurations have no external dependencies. This
creates ignored local `.terraform/` directories only. There are no apply or
destroy targets.

When AWS providers are introduced, initialization will need provider downloads;
validation must still remain independent of live AWS infrastructure. Commit
root configuration dependency lock files once provider versions are selected.

Read [CONTRIBUTING.md](CONTRIBUTING.md) for naming and ownership rules, and
[docs/architecture.md](docs/architecture.md) for the planned integration.
