# ADR-0008: JWT Authentication

## Status

Accepted

## Date

2026-12-29

## Context

BidWheel requires centralized identity management
and distributed authentication enforcement.

Microservices must independently validate authenticated
requests without requiring a centralized request
for every ordinary API operation.

## Decision

BidWheel uses JWT access tokens signed with RS256
and opaque refresh tokens.

The Identity Service issues authentication tokens.

Public signing keys are distributed through JWKS.

The API Gateway and destination microservices
validate access tokens.

User sessions are stored in PostgreSQL.

Refresh token rotation is enabled.

Authorization combines RBAC with resource-level
authorization.

Autonomous internal service requests use dedicated
service JWTs.

Google authentication uses OpenID Connect
with Authorization Code Flow and PKCE.

Password hashing uses Argon2id.

Redis and MFA are outside the initial implementation scope.

## Alternatives Considered

### Centralized Session Validation

Simplifies immediate session revocation but creates
a runtime dependency on the Identity Service.

### External Identity Management Platform

Provides additional identity features but introduces
another infrastructure dependency.

## Consequences

### Positive

- Distributed access token validation.
- Centralized identity ownership.
- Independent service authentication.
- Public-key-based token verification.

### Negative

- Signing key management.
- Refresh token lifecycle complexity.
- Immediate revocation requires additional state checks.
- Requires consistent validation across languages.

## Related Documents

- Security Architecture.
- Communication Architecture.
