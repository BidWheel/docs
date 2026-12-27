# Database Architecture

## Overview

BidWheel follows the Database per Service pattern.

Each stateful microservice owns a dedicated PostgreSQL database. The local development environment uses a single PostgreSQL 17 instance to reduce infrastructure complexity and resource consumption.

## Database Ownership

| Service | Database | Database User |
|---|---|---|
| Identity Service | `identity_db` | `identity_user` |
| Marketplace Service | `marketplace_db` | `marketplace_user` |
| Catalog Service | `catalog_db` | `catalog_user` |
| Notification Service | `notification_db` | `notification_user` |
| Analytics Service | `analytics_db` | `analytics_user` |

The API Gateway does not require a dedicated database.

## Database Architecture Diagram

```mermaid
flowchart LR
    ID["Identity Service"]
    MP["Marketplace Service"]
    CT["Catalog Service"]
    NT["Notification Service"]
    AN["Analytics Service"]

    subgraph PG["PostgreSQL 17"]
        IDDB[("identity_db")]
        MPDB[("marketplace_db")]
        CTDB[("catalog_db")]
        NTDB[("notification_db")]
        ANDB[("analytics_db")]
    end

    ID -->|identity_user| IDDB
    MP -->|marketplace_user| MPDB
    CT -->|catalog_user| CTDB
    NT -->|notification_user| NTDB
    AN -->|analytics_user| ANDB

    classDef service fill:#2563eb20,stroke:#2563eb
    classDef database fill:#16a34a20,stroke:#16a34a

    class ID,MP,CT,NT,AN service
    class IDDB,MPDB,CTDB,NTDB,ANDB database
```

## Database Isolation

- Each service accesses its own database using dedicated credentials.
- Direct access to another service's database is prohibited.
- Cross-database joins and foreign keys are prohibited.
- External entities are referenced by their UUIDs.
- Services exchange data through REST APIs and RabbitMQ events.

## Database Conventions

- Table and column names use snake_case.
- Entity identifiers use UUID v7.
- Timestamps are stored in UTC.
- Database schema changes are managed through migrations.
- Each service is responsible for its own schema, indexes and constraints.
- Automatic ORM schema synchronization must be disabled.

## Database Provisioning

Database provisioning is managed by the `infrastructure` repository.

The bootstrap container automatically creates databases, creates dedicated users, assigns ownership and configures access permissions.

Provisioning is idempotent and preserves existing data.

## Connection Configuration

| Environment | Host | Port |
|---|---|---|
| Local application | `127.0.0.1` | Configured through `DB_PORT` |
| Docker network | `postgres` | `5432` |

Database credentials must be provided through environment variables.

## Responsibilities

| Responsibility | Owner |
|---|---|
| PostgreSQL infrastructure | Tech Lead |
| Database and user provisioning | Tech Lead |
| Schema design | Service developer |
| Database migrations | Service developer |
| Database integration tests | Service developer |
| Architecture and schema review | Tech Lead |

## Data Persistence

PostgreSQL data is stored in a persistent Docker volume.

## Production Considerations

The current architecture is designed for local development. Production deployment may introduce separate database instances, migration roles, automated backups and centralized secret management.