# Service Communication Architecture

## Overview

BidWheel uses synchronous and asynchronous communication between microservices.

| Communication | Technology | Purpose |
|---|---|---|
| Client-to-service | HTTPS / REST | Client requests through the API Gateway |
| Service-to-service | REST | Direct synchronous communication |
| Event-driven communication | RabbitMQ | Asynchronous event delivery |
| API contracts | OpenAPI 3.1 | REST API specifications |
| Event contracts | JSON Schema | Event structure validation |

## Synchronous Communication

Frontend applications access backend functionality through the API Gateway.

Internal microservices communicate directly with each other using REST APIs over the internal network.

Service addresses are configured through environment variables.

### Communication Rules

- Use JSON as the primary data exchange format.
- Follow the shared API contracts.
- Configure request timeouts.
- Handle unavailable upstream services.
- Avoid unnecessary chains of synchronous requests.
- Retry only operations that can be safely repeated.

```mermaid
flowchart LR
    FE["Frontend"] -->|REST| GW["API Gateway"]
    GW --> MP["Marketplace"]
    GW --> ID["Identity"]
    MP -->|Internal REST| ID
    MP -->|Internal REST| CT["Catalog"]
```

## Authentication and Authorization

Authentication is handled by the Identity Service.

The API Gateway and backend services validate access tokens for protected operations.

Each microservice is responsible for enforcing its own authorization rules, resource ownership checks and business restrictions.

Public endpoints explicitly declare that authentication is not required in their API contracts.

Authentication between services performing background operations will be specified separately.

## Asynchronous Communication

RabbitMQ is used for asynchronous event delivery between microservices.

An event producer publishes an event to a shared exchange. RabbitMQ routes the event to queues based on their configured bindings.

Event producers do not need to know their consumers.

## RabbitMQ Topology

BidWheel uses a single shared topic exchange.

| Property | Value |
|---|---|
| Exchange name | `bidwheel.events` |
| Exchange type | Topic |
| Durable exchange | Yes |
| Message format | JSON |

Each consuming service owns its queues and routing key bindings.

Example queues:

- `notification.queue`
- `analytics.queue`

### Routing Key Convention

```text
<domain>.<entity>.<action>.v<version>
```

Examples:

```text
identity.user.registered.v1
identity.user.email-verified.v1
identity.dealer.approved.v1
marketplace.request.created.v1
marketplace.offer.created.v1
marketplace.offer.accepted.v1
```

Routing keys and corresponding event schemas must remain consistent.

## Event Structure

Every event follows the shared event envelope defined in the `contracts` repository.

```json
{
  "eventId": "01941f29-7c00-7000-8000-000000000001",
  "eventType": "identity.user.registered",
  "schemaVersion": 1,
  "occurredAt": "2026-12-26T12:00:00Z",
  "producer": "identity-service",
  "payload": {
    "userId": "01941f29-7c00-7000-8000-000000000002",
    "role": "buyer"
  }
}
```

## Transactional Outbox

Critical business events use the Transactional Outbox pattern.

Business data and the corresponding outbox record are saved within the same database transaction.

An outbox publisher reads pending events and publishes them to RabbitMQ. An event is marked as published after successful broker confirmation and routing.

Outbox records remain available for retry when publication fails.

Consumers must support duplicate message delivery.

```mermaid
sequenceDiagram
    participant I as Identity
    participant DB as PostgreSQL
    participant O as Outbox Publisher
    participant R as RabbitMQ
    participant A as Analytics

    I->>DB: BEGIN
    I->>DB: Insert user
    I->>DB: Insert outbox event
    I->>DB: COMMIT
    O->>DB: Read pending event
    O->>R: Publish event
    R-->>O: Publisher confirmation
    O->>DB: Mark event as published
    R->>A: Deliver event
    A->>A: Process and persist event
    A-->>R: Acknowledge
```

## Message Processing

BidWheel targets at-least-once delivery for critical events.

Consumers must:

- Validate incoming event payloads.
- Process events idempotently using `eventId`.
- Acknowledge messages after successful processing.
- Handle temporary and permanent processing failures.
- Use bounded retry attempts.
- Route failed messages to a Dead Letter Queue when retries are exhausted.

## Error Handling

REST errors follow the RFC 9457 Problem Details format.

| HTTP Status | Meaning |
|---|---|
| 400 | Invalid request |
| 401 | Authentication required or invalid |
| 403 | Insufficient permissions |
| 404 | Resource not found |
| 409 | Business or resource state conflict |
| 429 | Rate limit exceeded |
| 500 | Internal server error |
| 502 | Invalid or unavailable upstream response |
| 503 | Service unavailable |
| 504 | Upstream request timeout |

## Observability

Services should propagate request identifiers across synchronous requests and include them in structured logs.

Asynchronous event processing should include event identifiers in logs.

Passwords, authentication tokens and sensitive personal information must not be included in logs.

## Contract Management

All REST specifications and event schemas are maintained in the `contracts` repository.

Communication contract changes require coordination with affected service owners.

Breaking changes require an appropriate contract version change and a migration plan.

## Implementation Status

REST contracts and initial event schemas have been prepared.

RabbitMQ integration, Transactional Outbox processing, retry queues and Dead Letter Queues will be implemented incrementally according to the product backlog.