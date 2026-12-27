# System Architecture Overview

## Introduction

BidWheel is a microservice-based platform that connects potential vehicle buyers with dealerships in the Canadian market.

The architecture supports independent development, deployment, and integration of services implemented in Go, TypeScript, and Python.

## Architecture Principles

- Microservice architecture.
- Clear service responsibilities and domain boundaries.
- Independent service development.
- Database ownership per service.
- Contract-first API development.
- Synchronous communication through REST.
- Asynchronous communication through RabbitMQ.
- Containerized development environments.
- Centralized API and event specifications.
- Automated validation through CI pipelines.

## System Components

| Component | Responsibility |
|---|---|
| Frontend | User interfaces and interaction with the API Gateway |
| API Gateway | Central API entry point, routing and authentication checks |
| Identity Service | Authentication, authorization, accounts and dealership management |
| Marketplace Service | Purchase requests, dealership offers and negotiations |
| Catalog Service | Vehicle catalog and external data integrations |
| Notification Service | Email and in-app notification delivery |
| Analytics Service | Event processing, business analytics and reporting |
| PostgreSQL | Persistent service data |
| RabbitMQ | Asynchronous message delivery |

## System Architecture Diagram

```mermaid
flowchart TD
    FE["Frontend"]
    GW["API Gateway"]

    FE -->|HTTPS / REST| GW

    subgraph Backend["Backend Services"]
        ID["Identity Service · Go"]
        MP["Marketplace Service · NestJS"]
        CT["Catalog Service · Python"]
        NT["Notification Service · NestJS"]
        AN["Analytics Service · Python"]
    end

    GW --> ID
    GW --> MP
    GW --> CT
    GW --> NT

    ID -.-> MQ["RabbitMQ"]
    MP -.-> MQ
    CT -.-> MQ

    MQ -.-> NT
    MQ -.-> AN

    ID --> PG[("PostgreSQL")]
    MP --> PG
    CT --> PG
    NT --> PG
    AN --> PG

    classDef service fill:#2563eb20,stroke:#2563eb
    classDef broker fill:#f59e0b20,stroke:#f59e0b
    classDef database fill:#16a34a20,stroke:#16a34a

    class ID,MP,CT,NT,AN,GW,FE service
    class MQ broker
    class PG database
```

The diagram represents the target system architecture.
Each stateful service owns a separate database within a
shared PostgreSQL instance.

Solid arrows represent synchronous communication or
database connections. Dashed arrows represent asynchronous
event delivery through RabbitMQ.

## Communication

Frontend applications communicate with backend services through the API Gateway.

Backend services use REST for synchronous communication and RabbitMQ for asynchronous event delivery.

API specifications and event schemas are maintained in the centralized `contracts` repository.

## Data Management

Each stateful microservice owns a dedicated PostgreSQL database.

Services must access data owned by other services through their published APIs or events.

Database migrations are maintained by the corresponding service repositories.

## Infrastructure

The local development environment is managed through Docker Compose in the `infrastructure` repository.

Each backend service provides its own Dockerfile. The infrastructure repository coordinates the execution of the complete system.

## Architecture Status

PostgreSQL infrastructure and the initial communication contracts have been prepared.

Service implementations, RabbitMQ integration, and full system orchestration will be introduced incrementally.