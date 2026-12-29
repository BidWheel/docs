# Event Communication Standards

## 1. Overview

BidWheel uses asynchronous events to communicate
business changes between independent microservices.

RabbitMQ is used as the message broker.

Event contracts are maintained as versioned
JSON Schema definitions in the contracts repository.

## 2. Message Broker

| Component | Configuration |
|---|---|
| Broker | RabbitMQ |
| Exchange type | Topic |
| Exchange name | bidwheel.events |
| Delivery model | At least once |
| Publication pattern | Transactional Outbox |

## 3. Event Design

Events represent facts that have already occurred
within a business domain.

Examples:

- User registered.
- Email verified.
- Dealer approved.
- Purchase request created.
- Offer submitted.

Events should describe business changes rather
than implementation details.

## 4. Event Ownership

Each event has a clearly defined producer.

Examples:

| Event | Producer |
|---|---|
| User registered | Identity Service |
| Dealer approved | Identity Service |
| Purchase request created | Marketplace Service |
| Offer submitted | Marketplace Service |

Consumers must not modify the source event
or assume ownership of producer data.

## 5. Routing Keys

Events are routed through the shared topic exchange.

Routing keys should identify the owning domain,
business event, and contract version.

The contracts repository defines authoritative
event names, routing keys, and versions.

## 6. Event Structure

Every event must follow the shared event envelope.

The envelope and payload are validated using
their corresponding JSON Schema definitions.

Event structures, field names, and required properties
must not be independently redefined by consumers.

## 7. Event Versioning

Published event versions must remain stable.

Backward-compatible changes may extend
existing contracts where appropriate.

Breaking changes require a new event version.

Producers and consumers must coordinate
the introduction of incompatible versions.

## 8. Transactional Outbox

Business events requiring reliable publication
must use the Transactional Outbox pattern.

```mermaid
flowchart TD
    A["Business Operation"] --> B["Database Transaction"]
    B --> C["Business Data"]
    B --> D["Outbox Record"]
    D --> E["Outbox Publisher"]
    E --> F["RabbitMQ"]
    F --> G["Consumer Queue"]
    G --> H["Event Consumer"]
```

Business data and outbox records must be persisted
within the same local database transaction.

The publisher marks an event as published only
after successful broker confirmation.

Routing failures must also be detected and handled
according to the publisher configuration.

## 9. Consumer Responsibilities

Consumers must:

- Validate received events.
- Handle supported event versions.
- Process events idempotently.
- Handle temporary failures.
- Acknowledge messages after successful processing.
- Record relevant processing errors.

Consumers must not assume exactly-once delivery.

## 10. Idempotency

Duplicate events must not result in duplicate
business operations.

Consumers should use durable event-processing
records or equivalent mechanisms.

Business side effects and event-processing records
should be committed atomically where possible.

## 11. Retry Handling

Temporary processing failures may be retried.

Retries must be bounded and should use
an appropriate delay or backoff strategy.

Permanent failures must not produce
unlimited immediate retry loops.

Messages that cannot be processed should be routed
to a Dead Letter Queue for investigation.

## 12. Queue Ownership

Each consuming service owns its queues.

Independent consumers should not share a queue
unless they intentionally process the same workload.

Queue names and bindings must be documented.

Durable queues and persistent messages should
be used for events requiring reliable delivery.

## 13. Event Ordering

Consumers must not assume global event ordering.

Business operations that depend on ordering
must explicitly handle stale or out-of-order events.

## 14. Event Security

Events must not contain unnecessary
personal information or reusable credentials.

Passwords and authentication tokens must
never be published as business events.

Sensitive notification delivery commands require
restricted producer and consumer access.

RabbitMQ credentials must be isolated per service.

## 15. Event Observability

Event processing logs should include:

- Event identifier.
- Event type.
- Correlation identifier.
- Processing result.
- Relevant failure information.

Sensitive payload values must not be logged.

## 16. Contract Validation

The contracts repository validates event schemas
and example payloads using AJV and GitHub Actions.

Producer and consumer implementations must also
be tested against the corresponding contracts.

## 17. References

- [Communication Architecture](../architecture/communication.md)
- [ADR-0005: RabbitMQ Message Broker](../adr/0005-rabbitmq-message-broker.md)
- [ADR-0007: Transactional Outbox](../adr/0007-transactional-outbox.md)
