# ADR-0006: Contract-First Development

## Status

Accepted

## Date

2026-12-29

## Context

BidWheel services are developed independently using
multiple programming languages.

Inconsistent API and event structures could cause
integration failures and unnecessary coordination.

## Decision

BidWheel adopts contract-first development.

Shared contracts are maintained in a dedicated
contracts repository.

The repository contains:

- OpenAPI specifications.
- JSON Schema event definitions.
- Shared schemas.
- Example payloads.

Contract validation is performed through GitHub Actions.

OpenAPI specifications are validated using Redocly.

JSON Schema definitions and examples are validated
using AJV.

Breaking changes require explicit review and
appropriate contract versioning.

## Alternatives Considered

### Code-First Development

Generates contracts from implementations but can
create implementation-driven integration dependencies.

### Informal Documentation

Requires less initial effort but provides no
automated contract validation.

## Consequences

### Positive

- Consistent cross-service communication.
- Independent frontend and backend development.
- Automated contract validation.
- Earlier detection of integration problems.

### Negative

- Additional documentation effort.
- Contract changes require coordination.
- Implementations must remain synchronized with contracts.
- Schema validation alone does not prove implementation compliance.

## Related Documents

- REST API Standards.
- Event Contracts.
- Communication Architecture.
