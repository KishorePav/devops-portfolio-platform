# Architecture

## Delivery flow

```mermaid
flowchart TD
    Developer[Developer] --> GitHub[GitHub]
    GitHub --> CI[CI quality gates]
    CI --> ECR[Amazon ECR]
    ECR --> EKS[Amazon EKS]
    Terraform[Terraform] --> VPC[VPC and IAM]
    Terraform --> EKS
    Helm[Helm release] --> EKS
```

## Design decisions

- **EKS nodes use private subnets.** Public subnets are reserved for internet-facing load balancers.
- **Images are immutable.** Deployment tags use the Git commit SHA and ECR rejects tag overwrites.
- **GitHub Actions uses OIDC.** CI does not require long-lived AWS access keys.
- **The application runs as non-root.** Its container uses a distroless runtime and a read-only filesystem.
- **Availability controls are enabled.** Multiple replicas, topology spread, probes, HPA and a disruption budget reduce avoidable downtime.
- **Deployments are atomic.** Helm automatically rolls back a failed release.

## Deliberate limits

The repository demonstrates a focused platform baseline. Production extensions would include a private EKS API endpoint, VPC endpoints, an AWS Load Balancer Controller, ExternalDNS, External Secrets, centralized logs, metrics and policy enforcement.

