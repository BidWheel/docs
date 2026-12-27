# Service Architecture

## Overview

BidWheel consists of independently developed microservices. Each service is responsible for a specific business domain and manages its own data.

## Service Registry

| Service | Repository | Technology | Database |
|---|---|---|---|
| API Gateway | `api-gateway` | Go | — |
| Identity | `identity-service` | Go | `identity_db` |
| Marketplace | `marketplace-service` | NestJS | `marketplace_db` |
| Catalog | `catalog-service` | Python / Flask | `catalog_db` |
| Notifications | `notification-service` | NestJS | `notification_db` |
| Analytics | `analytics-service` | Python | `analytics_db` |
| Frontend | `frontend` | TypeScript | — |

## API Gateway

Central entry point for client applications.

### Responsibilities

- HTTP request routing.
- Access token validation.
- Request forwarding.
- Rate limiting.
- CORS configuration.
- Request logging and tracing.
- Upstream timeout handling.
- Standardized gateway error responses.

## Identity Service

Responsible for user identity, authentication and account management.

### Responsibilities

- Buyer and dealer registration.
- User authentication.
- Access and refresh token management.
- Email verification.
- Password recovery.
- User profile management.
- Role-based access control.
- Dealership profiles.
- Dealership approval and moderation.
- Account status management.

## Marketplace Service

Responsible for the core marketplace business domain.

### Responsibilities

- Vehicle purchase requests.
- Request lifecycle management.
- Dealer request feed.
- Dealership offers.
- Offer lifecycle management.
- Price negotiations.
- Offer acceptance and rejection.
- Request expiration and closure.
- Marketplace business rule validation.

Purchase requests, offers and negotiations are managed within the same service to maintain transactional consistency.

## Catalog Service

Responsible for vehicle reference data.

### Responsibilities

- Vehicle makes and models.
- Vehicle generations and specifications.
- Vehicle catalog search and filtering.
- External automotive data provider integration.
- Data normalization.
- Catalog synchronization.
- Catalog caching when required.

## Notification Service

Responsible for delivering notifications to platform users.

### Responsibilities

- Email notification delivery.
- In-app notifications.
- Notification templates.
- Notification history.
- Notification preferences.
- Delivery status tracking.
- Retry and failure handling.
- Consumption of relevant RabbitMQ events.

## Analytics Service

Responsible for collecting and processing analytical data.

### Responsibilities

- Platform event collection.
- Event validation and deduplication.
- Data aggregation.
- Business metrics calculation.
- Conversion funnel analysis.
- Reporting and data exports.
- Consumption of analytical events from RabbitMQ.

The Analytics Service receives data through published APIs, events or approved exports.

## Frontend

Responsible for user-facing application functionality.

### Responsibilities

- Public pages.
- Authentication interfaces.
- Buyer dashboard.
- Dealer dashboard.
- Administration interfaces.
- Vehicle browsing and request creation.
- Offer comparison and negotiations.
- Notification interfaces.
- Responsive design.

Frontend communicates with backend services through the API Gateway.

## Service Boundary Rules

- Each service owns its business logic and database schema.
- Services communicate through published REST APIs and RabbitMQ events.
- Direct access to another service's database is prohibited.
- Business rules must be enforced by the responsible backend service.
- Authorization checks must be implemented within the responsible service.
- Shared API and event definitions are maintained in the `contracts` repository.
- Changes affecting multiple services must be coordinated with their owners.

## Architecture Status

The responsibilities described in this document represent the target architecture. Individual capabilities will be implemented incrementally according to the product backlog.