# ADR-0005: RabbitMQ Message Broker

## Status

Accepted

## Date

2026-12-29

## Context

Certain business operations must trigger asynchronous
processing without blocking synchronous API requests.

Examples include notifications, analytics processing,
and cross-service business event propagation.

## Decision

BidWheel uses RabbitMQ as its message broker.

The system uses a shared topic exchange:

bidwheel.events

Events use versioned contracts and routing keys.

Consumers maintain independently managed queues.

Durable messaging, publisher confirmations,
consumer acknowledgements, retry handling, and
idempotent processing must be supported where required.

## Alternatives Considered

### Apache Kafka

Provides durable event streaming and replay capabilities
but increases operational complexity for the MVP.

### REST-Only Communication

Reduces infrastructure requirements but introduces
stronger runtime coupling between services.

## Consequences

### Positive

- Asynchronous communication.
- Reduced runtime coupling.
- Flexible event routing.
- Independent event consumers.

### Negative

- Additional infrastructure component.
- Eventual consistency.
- Potential duplicate message delivery.
- Requires message failure handling.

## Related Documents

- Communication Architecture.
- Event Contracts.
- ADR-0007.
