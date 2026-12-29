# ADR-0009: Docker Compose Infrastructure

## Status

Accepted

## Date

2026-12-29

## Context

BidWheel requires reproducible development environments
for multiple independently developed services.

The project targets zero recurring infrastructure
expenses during MVP development.

## Decision

BidWheel uses Docker and Docker Compose.

Infrastructure configuration is maintained in
a dedicated infrastructure repository.

Individual services maintain their own Dockerfiles.

The planned infrastructure includes:

- PostgreSQL.
- RabbitMQ.
- Mailpit.
- GitHub Container Registry.
- Caddy reverse proxy.

GitHub Actions is used for continuous integration
and planned container image publishing.

Local development must remain independent of
cloud hosting availability.

Oracle Cloud Always Free is a potential shared
hosting option, subject to resource availability.

Kubernetes and Redis are outside the initial scope.

## Alternatives Considered

### Kubernetes

Provides advanced container orchestration but introduces
unnecessary operational complexity for the initial project.

### Manual Service Installation

Avoids container orchestration but reduces environment
consistency and reproducibility.

## Consequences

### Positive

- Reproducible development environments.
- Simplified local setup.
- Portable container images.
- Low operational complexity.
- Supports the zero-cost objective.

### Negative

- Limited orchestration capabilities.
- Manual scaling and recovery.
- Single-host deployment limitations.
- No guaranteed availability of free cloud hosting.

## Related Documents

- Infrastructure Architecture.
- Database Architecture.
