# ADR-0007: Transactional Outbox

## Status

Accepted

## Date

2026-12-29

## Context

Business operations may require both database
updates and event publication.

Performing these operations independently can
result in committed data without the corresponding event.

## Decision

BidWheel adopts the Transactional Outbox pattern
for business events requiring reliable publication.

Business data and outbox records are written
within the same local database transaction.

An outbox publisher reads pending records and
publishes the events to RabbitMQ.

Records are marked as published only after
successful broker confirmation.

Consumers must support idempotent event processing.

The system targets at-least-once delivery rather
than assuming exactly-once processing.

## Alternatives Considered

### Direct Event Publication

Simpler implementation but introduces reliability
problems between database commits and publication.

### Distributed Transactions

Provides stronger coordination but increases
complexity and coupling between infrastructure components.

## Consequences

### Positive

- Atomic persistence of business data and pending events.
- Recoverable publication failures.
- Improved event publication reliability.
- Reduced risk of lost business events.

### Negative

- Additional database tables.
- Background publisher implementation.
- Outbox cleanup requirements.
- Duplicate event handling.
- Eventual consistency.

## Related Documents

- Database Architecture.
- Communication Architecture.
- ADR-0005.
