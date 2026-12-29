# BidWheel Technical Documentation

Centralized engineering documentation for the
BidWheel microservices-based marketplace platform.

<!-- BIDWHEEL-DOCS-INDEX -->

## Getting Started

New developers should begin with the
[Developer Onboarding Guide](ONBOARDING.md).

## Architecture

| Document | Description |
|---|---|
| [System Overview](architecture/overview.md) | High-level system architecture |
| [Services](architecture/services.md) | Service boundaries and responsibilities |
| [Databases](architecture/databases.md) | Data ownership and persistence |
| [Communication](architecture/communication.md) | REST and asynchronous events |
| [Infrastructure](architecture/infrastructure.md) | Containers, environments, and deployment |
| [Security](architecture/security.md) | Authentication and authorization |

## Engineering Standards

| Document | Description |
|---|---|
| [REST API Standards](standards/api.md) | API design and communication conventions |
| [Event Standards](standards/events.md) | Asynchronous messaging conventions |
| [Git Workflow](standards/git-workflow.md) | Branching, commits, and merging |
| [Code Review](standards/code-review.md) | Engineering standards and Definition of Done |
| [Testing](standards/testing.md) | Automated testing and QA requirements |

## Architecture Decision Records

Architectural decisions are maintained in the
[ADR directory](adr/README.md).

New significant architectural decisions must be
documented and reviewed by the technical lead.

## Project Repositories

| Repository | Responsibility |
|---|---|
| [api-gateway](https://github.com/BidWheel/api-gateway) | API entry point and request routing |
| [identity-service](https://github.com/BidWheel/identity-service) | Authentication and account management |
| [marketplace-service](https://github.com/BidWheel/marketplace-service) | Marketplace business operations |
| [catalog-service](https://github.com/BidWheel/catalog-service) | Vehicle catalog |
| [notification-service](https://github.com/BidWheel/notification-service) | Notification delivery |
| [analytics-service](https://github.com/BidWheel/analytics-service) | Analytics and reporting |
| [frontend](https://github.com/BidWheel/frontend) | User interface |
| [infrastructure](https://github.com/BidWheel/infrastructure) | Local infrastructure and deployment |
| [contracts](https://github.com/BidWheel/contracts) | Shared API and event contracts |
| [docs](https://github.com/BidWheel/docs) | Engineering documentation |

## Documentation Maintenance

Documentation must evolve together with the project.

Architectural changes, new service responsibilities,
and updated engineering standards must be reflected
in the corresponding documentation.

<!-- END-BIDWHEEL-DOCS-INDEX -->
