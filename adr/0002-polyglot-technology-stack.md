# ADR-0002: Polyglot Technology Stack

## Status

Accepted

## Date

2026-12-29

## Context

BidWheel developers have different programming language
preferences and educational objectives.

The architecture should support multiple technologies
without creating implementation-level dependencies
between services.

## Decision

BidWheel adopts a polyglot technology stack.

The planned backend technologies include:

- Go for Identity Service and API Gateway.
- TypeScript and NestJS for business services.
- Python for data-oriented services.

Services remain interoperable through REST APIs,
versioned event contracts, and standardized data formats.

Technology-specific implementation details must remain
internal to the corresponding service.

## Alternatives Considered

### Single Programming Language

Simplifies tooling, maintenance, and developer onboarding,
but reduces technological flexibility.

### Unrestricted Technology Selection

Provides maximum flexibility but increases maintenance
and infrastructure complexity.

## Consequences

### Positive

- Developers can use their preferred languages.
- Technologies can match service requirements.
- Broader educational experience.
- Independent implementation strategies.

### Negative

- Multiple dependency ecosystems.
- Different build and testing tools.
- Increased cross-language integration requirements.
- More complex technical reviews.

## Related Documents

- Service Architecture.
- Communication Architecture.
