# Infrastructure Architecture

## 1. Overview

BidWheel uses a containerized infrastructure designed to support
independent microservice development, integration, and deployment.

The infrastructure follows these principles:

- Zero monthly infrastructure budget.
- Reproducible development environments.
- Independent microservice deployment.
- Infrastructure as Code.
- Environment isolation.
- Minimal operational complexity.

## 2. Technology Stack

| Component | Technology |
|---|---|
| Containerization | Docker |
| Orchestration | Docker Compose |
| Database | PostgreSQL 17 |
| Message Broker | RabbitMQ |
| Container Registry | GitHub Container Registry |
| CI/CD | GitHub Actions |
| Local Email Testing | Mailpit |
| Reverse Proxy | Caddy |
| Cloud Hosting Candidate | Oracle Cloud Always Free |

Kubernetes and Redis are outside the initial project scope.

## 3. Environments

### Local

The local environment is used for development and debugging.

It provides:

- PostgreSQL databases.
- Database provisioning.
- RabbitMQ (planned).
- Mailpit (planned).
- Optional containerized microservices.

Developers can run their services either directly on
their machines or inside Docker containers.

### Staging

The staging environment is used for integration testing,
QA, and feature validation.

It should:

- Run integrated microservices.
- Use container images from GHCR.
- Use isolated databases and configuration.
- Follow the same infrastructure architecture as production.

Initially, staging may run locally on demand.

A shared cloud-based staging environment may be introduced
if free hosting resources become available.

### Production

The production environment represents the stable,
publicly accessible version of BidWheel.

Production deployment is deferred until the MVP is ready.

## 4. Infrastructure Repository

The infrastructure repository is responsible for:

- Docker Compose configuration.
- Database provisioning scripts.
- Infrastructure environment configuration.
- Container networking.
- Persistent storage configuration.
- Deployment configuration.
- Infrastructure lifecycle management.

Individual microservices maintain their own:

- Dockerfiles.
- Application configuration.
- Database migrations.
- Application dependencies.
- Health check endpoints.

## 5. Container Registry

BidWheel uses GitHub Container Registry (GHCR)
to distribute container images.

Container images follow this naming convention:

ghcr.io/bidwheel/<service-name>:<tag>

Examples:

- ghcr.io/bidwheel/identity-service:develop
- ghcr.io/bidwheel/marketplace-service:main
- ghcr.io/bidwheel/catalog-service:develop

Supported image tags:

| Tag | Purpose |
|---|---|
| develop | Latest successful development build |
| main | Latest successful stable build |
| sha-<commit> | Build associated with a specific commit |

Commit-based tags should be preferred for
reproducible deployments.

## 6. Database Infrastructure

Local development uses a single PostgreSQL instance
with independently managed databases.

| Database | Service |
|---|---|
| identity_db | Identity Service |
| marketplace_db | Marketplace Service |
| catalog_db | Catalog Service |
| notification_db | Notification Service |
| analytics_db | Analytics Service |

Each database has a dedicated database role.

Database provisioning is managed by the infrastructure
repository through idempotent provisioning scripts.

Database schema migrations are owned by the
corresponding microservices.

## 7. Networking

Docker Compose provides internal container networking.

Services communicate using internal DNS names
when connected to the same Docker network.

Example:

postgres:5432

Applications running directly on the developer's
machine connect to PostgreSQL using:

127.0.0.1:5433

Only required ports should be exposed to the host machine.

In shared deployments, PostgreSQL, RabbitMQ,
and internal microservices should not be publicly exposed.

External API traffic is routed through the API Gateway.

## 8. Configuration and Secrets

Application and infrastructure configuration
is provided through environment variables.

Rules:

- Never commit secrets to version control.
- Provide `.env.example` files.
- Keep local `.env` files ignored by Git.
- Use dedicated credentials for each service.
- Keep environment configurations isolated.
- Use GitHub Actions secrets when required.
- Never embed credentials into container images.

## 9. Persistent Storage

Stateful infrastructure components use persistent storage.

Persistent data includes:

- PostgreSQL database files.
- RabbitMQ persistent data.

Docker volumes are used to preserve data across
container restarts and recreation.

Shared environments must define a backup strategy
before storing important data.

## 10. CI/CD

GitHub Actions is used for continuous integration
and container image distribution.

A typical microservice pipeline includes:

1. Dependency installation.
2. Code linting.
3. Automated testing.
4. Application build.
5. Docker image build.
6. Container image publishing to GHCR.

Deployment automation will be introduced
when a shared hosting environment is available.

## 11. Hosting Strategy

BidWheel aims to operate without recurring
infrastructure expenses during MVP development.

The primary hosting candidate is Oracle Cloud Always Free.

The proposed shared deployment uses a single
Linux virtual machine running Docker Compose.

Cloud hosting availability is not a requirement
for local development.

Paid infrastructure requires explicit team approval.

## 12. Implementation Status

| Component | Status |
|---|---|
| PostgreSQL | Implemented |
| Database provisioning | Implemented |
| Database roles | Implemented |
| Docker Compose | Implemented |
| RabbitMQ | Planned |
| Mailpit | Planned |
| GHCR publishing | Planned |
| Reverse proxy | Planned |
| Shared staging | Planned |
| Production deployment | Deferred |