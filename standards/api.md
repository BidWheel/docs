# REST API Standards

## 1. Overview

This document defines the REST API standards
for all BidWheel microservices.

All services must follow consistent communication
conventions regardless of their implementation language.

OpenAPI specifications maintained in the contracts
repository define the authoritative API contracts.

## 2. Communication

BidWheel uses REST over HTTP for synchronous communication.

External requests are routed through the API Gateway.

Internal services may communicate directly
when synchronous communication is required.

## 3. API Versioning

BidWheel uses URL-based API versioning.

Example:

```text
/api/v1/users
/api/v1/vehicles
/api/v1/purchase-requests
```

Breaking changes require appropriate API versioning
and technical review.

Health check endpoints may remain outside
the versioned business API.

## 4. Resource Naming

Resource names should:

- Use nouns instead of verbs.
- Use plural resource names.
- Use lowercase characters.
- Separate multiple words using hyphens.

Examples:

| Recommended | Avoid |
|---|---|
| /users | /getUsers |
| /vehicles | /getAllVehicles |
| /purchase-requests | /createPurchaseRequest |

Explicit action endpoints may be used when an operation
does not naturally fit standard resource semantics.

## 5. HTTP Methods

| Method | Purpose |
|---|---|
| GET | Retrieve resources |
| POST | Create resources or execute operations |
| PUT | Replace a resource |
| PATCH | Partially update a resource |
| DELETE | Remove a resource |

GET requests must not modify business state.

## 6. JSON Conventions

- Use camelCase property names.
- Use UUID v7 for newly generated domain identifiers.
- Serialize UUID identifiers as strings.
- Use RFC 3339 timestamps in UTC.
- Use enum values defined in contracts.
- Do not expose unnecessary internal fields.

Example:

```json
{
  "firstName": "John",
  "lastName": "Smith",
  "emailVerified": true,
  "createdAt": "2026-12-29T12:00:00Z"
}
```

## 7. Response Structure

BidWheel uses direct response bodies.

Successful responses must not introduce unnecessary
generic response wrappers.

Example:

```json
{
  "id": "019b6000-0000-7000-8000-000000000001",
  "firstName": "John",
  "lastName": "Smith"
}
```

Collection responses may contain pagination metadata
when defined by the corresponding API contract.

## 8. HTTP Status Codes

| Status | Meaning |
|---|---|
| 200 | Successful operation |
| 201 | Resource created |
| 202 | Operation accepted for asynchronous processing |
| 204 | Successful operation without a response body |
| 400 | Invalid request |
| 401 | Authentication required or invalid |
| 403 | Access denied |
| 404 | Resource not found |
| 409 | Resource or state conflict |
| 422 | Semantically invalid request |
| 429 | Rate limit exceeded |
| 500 | Internal server error |
| 502 | Invalid upstream response |
| 503 | Service unavailable |
| 504 | Upstream timeout |

A 204 response must not contain a response body.

## 9. Error Responses

Errors follow RFC 9457 Problem Details.

Content-Type: application/problem+json

Example:

```json
{
  "type": "about:blank",
  "title": "Bad Request",
  "status": 400,
  "detail": "The provided request is invalid.",
  "instance": "/api/v1/users"
}
```

Error responses must not expose:

- Stack traces.
- Database queries.
- Credentials.
- Internal implementation details.

Additional error fields must be documented
in the corresponding API contract.

## 10. Pagination

BidWheel uses page-based pagination.

Example:

```text
GET /api/v1/vehicles?page=1&pageSize=20
```

Suggested defaults for new contracts:

- Initial page: 1.
- Default page size: 20.
- Maximum page size: 100.

Example response:

```json
{
  "items": [],
  "page": 1,
  "pageSize": 20,
  "totalItems": 0,
  "totalPages": 0
}
```

Pagination must use deterministic ordering.

Existing published contract definitions take precedence
over illustrative examples in this document.

## 11. Filtering and Sorting

Filtering and sorting use query parameters.

Example:

```text
GET /api/v1/vehicles?brand=Toyota&sort=createdAt&order=desc
```

Supported filters and sorting fields must
be explicitly documented.

Unsupported values must be rejected appropriately.

## 12. Authentication and Authorization

Protected endpoints use Bearer access tokens.

```text
Authorization: Bearer <access-token>
```

Authentication is enforced at the API Gateway
and destination microservice.

Each service performs its own domain-level
authorization checks.

Public endpoints must be explicitly identified
in OpenAPI specifications.

See [Security Architecture](../architecture/security.md).

## 13. Request Validation

All external inputs must be validated.

Validation includes:

- Required properties.
- Data types.
- String length.
- Identifier formats.
- Allowed enum values.
- Business rules.

## 14. Request Correlation

Services should propagate a correlation identifier
across related requests and asynchronous events.

Correlation identifiers support distributed debugging
and structured logging.

The exact header and event fields must follow
the shared communication contracts.

## 15. API Contract Management

Contract and implementation changes may
be developed in parallel.

Related pull requests must be linked.

Breaking changes require explicit review
and coordinated integration.

API implementations must conform to
their corresponding OpenAPI specifications.

## 16. References

- [Communication Architecture](../architecture/communication.md)
- [Security Architecture](../architecture/security.md)
- [ADR-0004: REST Communication](../adr/0004-rest-communication.md)
- [ADR-0006: Contract-First Development](../adr/0006-contract-first-development.md)
- [RFC 9457](https://www.rfc-editor.org/rfc/rfc9457)
