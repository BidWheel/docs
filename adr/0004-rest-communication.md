# ADR-0004: REST Communication

## Status

Accepted

## Date

2026-12-29

## Context

BidWheel requires synchronous communication between
the frontend, API Gateway, and backend microservices.

Communication must remain independent of implementation
languages and frameworks.

## Decision

BidWheel uses REST over HTTP for synchronous communication.

External API requests are routed through the API Gateway.

Internal services communicate directly over REST
when an immediate response is required.

REST API conventions include:

- JSON payloads.
- camelCase property naming.
- UUID v7 identifiers.
- URL-based API versioning.
- Direct response bodies.
- RFC 9457 error responses.
- Page-based pagination.

API specifications are maintained using OpenAPI.

Authentication and authorization are enforced
at the gateway and destination service.

## Alternatives Considered

### gRPC

Provides strongly typed contracts and efficient
binary communication but introduces additional tooling.

### GraphQL

Provides flexible client-side data querying but
adds complexity to authorization and API management.

## Consequences

### Positive

- Language-independent communication.
- Simple debugging and testing.
- Broad ecosystem support.
- Accessible learning curve.

### Negative

- Runtime dependency between communicating services.
- Network latency.
- JSON serialization overhead.
- Requires timeout and failure handling.

## Related Documents

- Communication Architecture.
- REST API Standards.
