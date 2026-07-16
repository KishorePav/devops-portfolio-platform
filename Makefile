.PHONY: test build run image helm-lint terraform-fmt terraform-validate

test:
	go test -race -cover ./...

build:
	go build -o bin/api ./cmd/api

run:
	go run ./cmd/api

image:
	docker build -t portfolio-api:local .

helm-lint:
	helm lint deploy/helm/portfolio-api

terraform-fmt:
	terraform -chdir=infra/terraform fmt -check -recursive

terraform-validate:
	terraform -chdir=infra/terraform init -backend=false
	terraform -chdir=infra/terraform validate

