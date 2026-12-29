bash <<'BASH'
set -eu

if [ ! -s ONBOARDING.md ]; then
cat > ONBOARDING.md <<'EOF'
# Developer Onboarding

Welcome to the BidWheel development team!

This guide describes how to prepare your development
environment and start contributing to the project.

## 1. Required Software

All developers should install:

- Git.
- Docker Desktop or Docker Engine with Docker Compose.
- A preferred code editor or IDE.
- A runtime required by their assigned service.

Backend developers may additionally use:

- Postman or Bruno for API testing.
- DBeaver or another PostgreSQL client.

## 2. Project Access

Before starting development, make sure you have access to:

- BidWheel GitHub organization.
- Assigned service repositories.
- Project Trello board.
- Team communication channels.
- Project documentation.

GitHub organization:

https://github.com/BidWheel

## 3. Project Structure

The recommended local directory structure is:

```text
bid-wheel/
├── infrastructure/
├── contracts/
├── docs/
├── api-gateway/
├── identity-service/
├── marketplace-service/
├── catalog-service/
├── notification-service/
├── analytics-service/
└── frontend/
```

Developers do not need to clone every service repository.

Clone the infrastructure, contracts, documentation,
and the repositories required for your assigned tasks.

## 4. Clone Shared Repositories

```bash
mkdir -p bid-wheel
cd bid-wheel

git clone https://github.com/BidWheel/infrastructure.git
git clone https://github.com/BidWheel/contracts.git
git clone https://github.com/BidWheel/docs.git
```

Clone your assigned service repository.

Example:

```bash
git clone https://github.com/BidWheel/identity-service.git
```

## 5. Start Docker

Make sure Docker is running.

Verify the installation:

```bash
docker version
docker compose version
```

Both the Docker client and server must be available.

## 6. Initialize Infrastructure

Open the infrastructure repository:

```bash
cd infrastructure
```

Create the local environment configuration:

```bash
cp -n .env.example .env
```

Review the required environment variables.

Validate the Docker Compose configuration:

```bash
docker compose config --quiet
```

Start PostgreSQL:

```bash
docker compose up -d postgres
```

Provision the service databases:

```bash
docker compose run --rm bootstrap
```

Verify the container status:

```bash
docker compose ps
```

Inspect PostgreSQL logs if necessary:

```bash
docker compose logs postgres
```

The latest infrastructure README takes precedence
if infrastructure initialization changes.

## 7. Database Connections

The local PostgreSQL instance contains
independent service databases.

| Service | Database | Database Role |
|---|---|---|
| Identity | identity_db | identity_user |
| Marketplace | marketplace_db | marketplace_user |
| Catalog | catalog_db | catalog_user |
| Notification | notification_db | notification_user |
| Analytics | analytics_db | analytics_user |

When running applications directly on your machine:

```text
Host: 127.0.0.1
Port: 5433
```

When running applications inside Docker on
the same network as PostgreSQL:

```text
Host: postgres
Port: 5432
```

Use the database credentials defined in your
local infrastructure configuration.

Applications must not use PostgreSQL
superuser credentials.

Services must not access databases owned
by other services.

## 8. Configure Your Service

Navigate to your assigned service repository.

Follow its README and environment configuration
instructions.

The typical setup includes:

1. Install application dependencies.
2. Create local environment configuration.
3. Configure the service database connection.
4. Execute database migrations.
5. Start the application.
6. Verify its health endpoint.
7. Run automated tests.

Exact commands depend on the service technology
and repository configuration.

## 9. Development Technologies

| Technology | Usage |
|---|---|
| Go | Backend services and API Gateway |
| TypeScript / NestJS | Backend business services |
| Python | Data-oriented backend services |
| PostgreSQL | Data persistence |
| RabbitMQ | Asynchronous communication |
| Docker Compose | Local infrastructure |
| GitHub Actions | Continuous integration |
| OpenAPI | REST API contracts |
| JSON Schema | Event contracts |

## 10. Creating Your First Task Branch

Select an assigned task from Trello.

Once the repository's develop branch is available:

```bash
git switch develop
git pull --ff-only origin develop
git switch -c feature/username_task-description
```

Implement the assigned functionality.

Run local formatting, linting, build validation,
and tests before committing changes.

Example:

```bash
git add .
git commit -m "feat(service): implement assigned functionality"
git push -u origin feature/username_task-description
```

Review staged changes before committing.

Never commit local environment files or credentials.

## 11. Pull Request Workflow

```mermaid
flowchart TD
    A["Select Trello Task"] --> B["Create Task Branch"]
    B --> C["Implement Changes"]
    C --> D["Run Local Checks"]
    D --> E["Open Pull Request"]
    E --> F["GitHub Actions"]
    E --> G["Technical Lead Review"]
    F --> H{"All Requirements Passed?"}
    G --> H
    H -->|No| I["Address Feedback"]
    I --> D
    H -->|Yes| J["Squash and Merge"]
    J --> K["QA if Required"]
    K --> L["Task Completed"]
```

Pull requests must:

- Target develop.
- Include a descriptive title.
- Include a link to the Trello task.
- Include relevant testing information.
- Pass required CI checks.
- Receive technical lead approval.

## 12. Required Reading

Before implementing business functionality,
review the following documents:

### Architecture

- [System Overview](architecture/overview.md)
- [Service Architecture](architecture/services.md)
- [Database Architecture](architecture/databases.md)
- [Communication Architecture](architecture/communication.md)
- [Infrastructure Architecture](architecture/infrastructure.md)
- [Security Architecture](architecture/security.md)

### Engineering Standards

- [Git Workflow](standards/git-workflow.md)
- [REST API Standards](standards/api.md)
- [Event Standards](standards/events.md)
- [Code Review Standards](standards/code-review.md)
- [Testing Standards](standards/testing.md)

### Architectural Decisions

- [Architecture Decision Records](adr/README.md)

## 13. Troubleshooting

### Docker daemon is unavailable

Make sure Docker Desktop or Docker Engine is running.

### PostgreSQL connection fails

Verify:

- PostgreSQL container status.
- Host and port configuration.
- Database name.
- Database credentials.
- Local database provisioning.

### Service cannot connect to PostgreSQL from Docker

Verify that both containers are connected
to the appropriate Docker network.

Use postgres:5432 rather than localhost
when connecting through the shared network.

### Database tables are missing

Execute the migrations defined by your service.

Infrastructure provisioning creates databases
and roles, not application-specific tables.

### API or event contracts are unclear

Check the contracts repository before introducing
new request, response, or event formats.

### CI checks fail

Inspect the GitHub Actions workflow logs
and reproduce the failure locally.

## 14. Communication

Developers are encouraged to ask questions
whenever requirements or implementation details
are unclear.

Architectural changes must be discussed
with the technical lead.

Do not independently introduce breaking changes,
shared infrastructure dependencies, or new
communication standards.

## 15. Onboarding Checklist

- [ ] GitHub organization access received.
- [ ] Trello access received.
- [ ] Required development tools installed.
- [ ] Required repositories cloned.
- [ ] Local infrastructure running.
- [ ] Service database connection verified.
- [ ] Application dependencies installed.
- [ ] Database migrations executed.
- [ ] Assigned service running locally.
- [ ] Automated tests executed.
- [ ] Architecture documentation reviewed.
- [ ] Engineering standards reviewed.
- [ ] First task branch created.

Welcome to BidWheel!
EOF

echo "CREATED: ONBOARDING.md"
else
    echo "SKIPPED: ONBOARDING.md already contains content"
fi

if [ ! -s README.md ]; then
cat > README.md <<'EOF'
# BidWheel Technical Documentation

Centralized engineering documentation for the
BidWheel microservices-based marketplace platform.
EOF
fi

if ! grep -Fq '<!-- BIDWHEEL-DOCS-INDEX -->' README.md; then

cat >> README.md <<'EOF'

<!-- BIDWHEEL-DOCS-INDEX -->

## Getting Started

New developers should begin with the
[Developer Onboarding Guide](ONBOARDING.md).

## Architecture

| Document | Description |
|---|---|
| [System Overview](architecture/overview.md) | High-level system architecture |
| [Services](architecture/services.md) | Service boundaries and responsibilities |
| [Databases](architecture/databases.md) | Data ownership and persistence |
| [Communication](architecture/communication.md) | REST and asynchronous events |
| [Infrastructure](architecture/infrastructure.md) | Containers, environments, and deployment |
| [Security](architecture/security.md) | Authentication and authorization |

## Engineering Standards

| Document | Description |
|---|---|
| [REST API Standards](standards/api.md) | API design and communication conventions |
| [Event Standards](standards/events.md) | Asynchronous messaging conventions |
| [Git Workflow](standards/git-workflow.md) | Branching, commits, and merging |
| [Code Review](standards/code-review.md) | Engineering standards and Definition of Done |
| [Testing](standards/testing.md) | Automated testing and QA requirements |

## Architecture Decision Records

Architectural decisions are maintained in the
[ADR directory](adr/README.md).

New significant architectural decisions must be
documented and reviewed by the technical lead.

## Project Repositories

| Repository | Responsibility |
|---|---|
| [api-gateway](https://github.com/BidWheel/api-gateway) | API entry point and request routing |
| [identity-service](https://github.com/BidWheel/identity-service) | Authentication and account management |
| [marketplace-service](https://github.com/BidWheel/marketplace-service) | Marketplace business operations |
| [catalog-service](https://github.com/BidWheel/catalog-service) | Vehicle catalog |
| [notification-service](https://github.com/BidWheel/notification-service) | Notification delivery |
| [analytics-service](https://github.com/BidWheel/analytics-service) | Analytics and reporting |
| [frontend](https://github.com/BidWheel/frontend) | User interface |
| [infrastructure](https://github.com/BidWheel/infrastructure) | Local infrastructure and deployment |
| [contracts](https://github.com/BidWheel/contracts) | Shared API and event contracts |
| [docs](https://github.com/BidWheel/docs) | Engineering documentation |

## Documentation Maintenance

Documentation must evolve together with the project.

Architectural changes, new service responsibilities,
and updated engineering standards must be reflected
in the corresponding documentation.

<!-- END-BIDWHEEL-DOCS-INDEX -->
EOF

echo "UPDATED: README.md"
else
    echo "SKIPPED: README.md already contains documentation index"
fi

echo
echo "Documentation initialization completed."

BASH