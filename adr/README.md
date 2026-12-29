# Architecture Decision Records

This directory contains Architecture Decision Records (ADRs)
for the BidWheel project.

ADRs document significant architectural decisions, their
context, considered alternatives, and consequences.

## Decision Index

| ID | Decision | Status |
|---|---|---|
| 0001 | [Microservices Architecture](0001-microservices-architecture.md) | Accepted |
| 0002 | [Polyglot Technology Stack](0002-polyglot-technology-stack.md) | Accepted |
| 0003 | [Database per Service](0003-database-per-service.md) | Accepted |
| 0004 | [REST Communication](0004-rest-communication.md) | Accepted |
| 0005 | [RabbitMQ Message Broker](0005-rabbitmq-message-broker.md) | Accepted |
| 0006 | [Contract-First Development](0006-contract-first-development.md) | Accepted |
| 0007 | [Transactional Outbox](0007-transactional-outbox.md) | Accepted |
| 0008 | [JWT Authentication](0008-jwt-authentication.md) | Accepted |
| 0009 | [Docker Compose Infrastructure](0009-docker-compose-infrastructure.md) | Accepted |
| 0010 | [Multi-Repository Strategy](0010-multi-repository-strategy.md) | Accepted |

## ADR Statuses

- Proposed: Under discussion.
- Accepted: Approved architectural decision.
- Rejected: Decision was not approved.
- Deprecated: Decision is no longer applicable.
- Superseded: Replaced by a newer ADR.

## Creating an ADR

1. Copy template.md.
2. Assign the next available ADR number.
3. Describe the context and proposed decision.
4. Document alternatives and consequences.
5. Submit a pull request.
6. Obtain technical review and approval.

Accepted decisions should not be silently rewritten.

When an architectural decision changes, a new ADR should
be created and linked to the previous decision.

Accepted status represents architectural approval,
not necessarily completed implementation.
