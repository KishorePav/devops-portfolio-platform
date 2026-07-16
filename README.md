# Production-Ready Cloud Deployment Platform

[![CI](https://github.com/KishorePav/devops-portfolio-platform/actions/workflows/ci.yaml/badge.svg)](https://github.com/KishorePav/devops-portfolio-platform/actions/workflows/ci.yaml)

A portfolio implementation of a secure, observable and repeatable path from source code to Amazon EKS. It demonstrates the decisions expected in real platform work: immutable artifacts, infrastructure as code, workload hardening, deployment verification and operational recovery.

## What this demonstrates

| Area | Implementation |
| --- | --- |
| Application | Small Go HTTP service with structured logs, health endpoints and graceful shutdown |
| Container | Multi-stage build, distroless runtime and non-root user |
| Infrastructure | Terraform-managed VPC, private EKS nodes and immutable ECR repository |
| Kubernetes | Helm, probes, resource controls, HPA, PDB and topology spreading |
| Delivery | GitHub Actions, OIDC authentication, commit-SHA image tags and atomic releases |
| Security | Least-privilege workflow permissions, Trivy gate and hardened pod/container contexts |
| Operations | Deployment checks, incident commands, rollback and cost-cleanup runbook |

## Repository layout

```text
cmd/api/                     Go service and tests
deploy/helm/portfolio-api/   Kubernetes Helm chart
infra/terraform/             AWS VPC, EKS and ECR
.github/workflows/           CI and manual deployment workflows
docs/                        Architecture and operational runbook
scripts/                     Local cluster workflow
```

## Validate locally

Prerequisites: Go 1.22+, Docker, Kind, kubectl and Helm.

```bash
make test
./scripts/local-cluster.sh
kubectl port-forward service/portfolio-portfolio-api 8080:80 -n portfolio
curl http://localhost:8080/health/ready
```

## Provision AWS infrastructure

EKS, EC2 and NAT Gateway resources incur charges. Use a non-production AWS account with budgets and alerts configured.

```bash
cd infra/terraform
cp backend.hcl.example backend.hcl
terraform init -backend-config=backend.hcl
terraform plan -var=environment=dev
terraform apply -var=environment=dev
```

The remote-state S3 bucket and lock table are intentionally treated as prerequisites so that state infrastructure has an independent lifecycle.

## Deploy from GitHub Actions

1. Configure GitHub environments named `dev` and `stage`.
2. Create an AWS IAM role trusted by GitHub OIDC and store its ARN as `AWS_DEPLOY_ROLE_ARN`.
3. Run the **Deploy to AWS** workflow and select the environment.

No long-lived AWS access keys are stored in GitHub.

## Engineering trade-offs

- A managed EKS node group makes Kubernetes behavior visible, but costs more than ECS or a serverless platform.
- A single NAT gateway reduces development cost but is not availability-zone resilient. Production selects one gateway per AZ.
- The public EKS endpoint simplifies a portfolio deployment. A production environment should normally restrict or privatize cluster API access.
- The sample API has no external dependency, so readiness and liveness are intentionally separate endpoints but currently report the same underlying state.

See [architecture](docs/architecture.md), [operations runbook](docs/runbook.md) and [security policy](SECURITY.md) for detail.

## Cost safety

Do not leave the example environment running unnecessarily. Follow the cleanup procedure in the [runbook](docs/runbook.md) and confirm that dynamically created load balancers and volumes are gone.
