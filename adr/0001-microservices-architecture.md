# ADR-0001: Microservices Architecture

## Status

Accepted

## Date

2026-12-29

## Context

BidWheel is a team-based educational marketplace project.

The system contains multiple business domains and is
developed by engineers with different technical backgrounds.

The project aims to provide practical experience with
distributed systems, service integration, and CI/CD.

## Decision

BidWheel adopts a microservices architecture.

The system consists of:

- API Gateway.
- Identity Service.
- Marketplace Service.
- Catalog Service.
- Notification Service.
- Analytics Service.
- Frontend Application.

Each backend microservice owns its business domain,
application lifecycle, and data management.

## Alternatives Considered

### Monolithic Architecture

Simpler development and deployment, but limited
technological and deployment independence.

### Modular Monolith

Provides clear business boundaries with lower operational
complexity, but maintains a shared deployment lifecycle.

## Consequences

### Positive

- Independent service development.
- Clear service ownership.
- Flexible technology selection.
- Practical distributed systems experience.

### Negative

- Increased operational complexity.
- Distributed data consistency challenges.
- More complex integration testing.
- Network-related failures.

## Related Documents

- System Architecture.
- Service Architecture.
- Communication Architecture.
