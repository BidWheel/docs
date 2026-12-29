# ADR-0010: Multi-Repository Strategy

## Status

Accepted

## Date

2026-12-29

## Context

BidWheel consists of independently developed microservices
implemented using different technology stacks.

The project requires clear service ownership,
independent CI/CD pipelines, and shared engineering standards.

## Decision

BidWheel adopts a multi-repository strategy.

Each microservice maintains its own Git repository.

Shared project responsibilities are separated into:

- infrastructure: Infrastructure configuration and deployment.
- contracts: API specifications and event contracts.
- docs: Technical documentation and architectural decisions.
- .github: Organization-level documentation and templates.

Each service repository manages its own source code,
dependencies, tests, Dockerfile, and CI/CD workflows.

Cross-repository changes must be coordinated through
documented contracts and technical review.

## Alternatives Considered

### Monorepo

Simplifies atomic cross-service changes and centralized
tooling but requires coordination across technology stacks.

### Single Application Repository

Simplifies repository management but reduces
independent service ownership and lifecycle separation.

## Consequences

### Positive

- Clear repository ownership.
- Independent development workflows.
- Independent CI/CD pipelines.
- Technology-specific tooling.

### Negative

- Cross-repository coordination.
- Potential duplication of CI/CD configuration.
- More complex integration testing.
- Contract compatibility must be maintained explicitly.

## Related Documents

- System Architecture.
- Infrastructure Architecture.
- ADR-0006.
