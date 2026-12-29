# ADR-0003: Database per Service

## Status

Accepted

## Date

2026-12-29

## Context

Microservices require independent data ownership
and clearly defined persistence boundaries.

Shared database access would introduce tight coupling
between service implementations.

## Decision

Each stateful microservice owns a dedicated PostgreSQL
database and database role.

The local environment uses one PostgreSQL 17 instance
hosting the following databases:

- identity_db.
- marketplace_db.
- catalog_db.
- notification_db.
- analytics_db.

Services must not directly access databases owned
by other services.

Cross-service data access is implemented through
REST APIs and asynchronous events.

Database provisioning belongs to the infrastructure
repository.

Database migrations belong to individual microservices.

## Alternatives Considered

### Shared Database

Simplifies queries and transactions but creates
strong coupling between services.

### Separate PostgreSQL Instances

Provides stronger infrastructure isolation but
increases resource consumption and operational complexity.

## Consequences

### Positive

- Clear data ownership.
- Independent database migrations.
- Reduced database-level coupling.
- Dedicated service credentials.

### Negative

- No cross-service SQL joins.
- Distributed consistency challenges.
- Additional data synchronization requirements.
- Shared PostgreSQL instance remains a common failure point.

## Related Documents

- Database Architecture.
- Infrastructure Architecture.
