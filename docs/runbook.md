# Operations Runbook

## Verify a deployment

```bash
kubectl get deployment,pods,service,hpa,pdb -n portfolio
kubectl rollout status deployment/portfolio-portfolio-api -n portfolio
kubectl port-forward service/portfolio-portfolio-api 8080:80 -n portfolio
curl --fail http://localhost:8080/health/ready
```

## Investigate an unhealthy rollout

```bash
kubectl describe deployment portfolio-portfolio-api -n portfolio
kubectl get events -n portfolio --sort-by=.lastTimestamp
kubectl logs deployment/portfolio-portfolio-api -n portfolio --tail=200
helm history portfolio -n portfolio
```

Check image availability, probe failures, resource pressure, scheduling constraints, configuration changes and IAM permissions in that order.

## Roll back

The deployment workflow uses `helm upgrade --atomic`; a failed upgrade rolls back automatically. For an operator-initiated rollback:

```bash
helm history portfolio -n portfolio
helm rollback portfolio <REVISION> -n portfolio --wait
kubectl rollout status deployment/portfolio-portfolio-api -n portfolio
```

## Clean up chargeable AWS resources

First remove application-managed load balancers, then destroy the Terraform stack:

```bash
helm uninstall portfolio -n portfolio
terraform -chdir=infra/terraform destroy -var=environment=dev
```

Review the AWS console afterward for load balancers, NAT gateways and EBS volumes. Terraform should not be assumed to own resources created dynamically by Kubernetes controllers.

