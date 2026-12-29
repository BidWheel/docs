# Testing Standards

## 1. Overview

Automated testing is a mandatory part
of BidWheel development.

The project prioritizes meaningful tests
of critical business behavior.

No fixed code coverage percentage is required
during initial MVP development.

## 2. Testing Levels

### Unit Tests

Validate isolated business logic
and individual application components.

Examples:

- Business rules.
- Validation.
- Permission checks.
- State transitions.
- Data transformations.

### Integration Tests

Validate application components together
with relevant infrastructure dependencies.

Examples:

- Database repositories.
- Database migrations.
- HTTP endpoints.
- RabbitMQ publishers and consumers.
- External service integrations.

### Contract Tests

Validate compatibility between
implementations and shared contracts.

Schema validation alone does not replace
implementation-level contract testing.

### End-to-End Tests

Validate complete business flows
across integrated services.

End-to-end tests will be introduced
incrementally as the product develops.

## 3. Testing Strategy

```mermaid
flowchart TD
    A["End-to-End Tests"]
    B["Integration and Contract Tests"]
    C["Unit Tests"]

    A --- B
    B --- C

    classDef high fill:#6b21a8,color:#ffffff
    classDef middle fill:#1e40af,color:#ffffff
    classDef base fill:#166534,color:#ffffff

    class A high
    class B middle
    class C base
```

Most tests should focus on isolated business behavior.

Integration and end-to-end tests should provide
confidence in important interaction boundaries
and complete business scenarios.

## 4. Critical Business Logic

Critical functionality requires automated tests.

Examples:

- User registration.
- Authentication.
- Authorization.
- Password recovery.
- Session management.
- Dealer approval.
- Purchase request creation.
- Offer submission.
- Resource ownership validation.
- Notification processing.

## 5. Test Scenarios

Tests should cover relevant:

- Successful operations.
- Invalid input.
- Boundary conditions.
- Missing permissions.
- Expected failures.
- Duplicate requests.
- Duplicate events.
- Invalid state transitions.

## 6. Test Environment

Tests must use isolated configuration
and dedicated test data.

Integration tests should use a dedicated test database
or disposable infrastructure.

Tests must not access or modify production databases.

## 7. Testing Tools

Recommended tools:

| Technology | Tools |
|---|---|
| Go | Standard testing package |
| NestJS | Jest, Supertest |
| Python | pytest |
| Integration testing | Testcontainers or isolated Docker services |

Individual repositories manage their own testing tools.

## 8. Regression Testing

Bug fixes should include regression tests
where reasonably applicable.

Regression tests should demonstrate that
the previously identified issue no longer occurs.

## 9. Event Testing

Event-driven services must test relevant:

- Event schema validation.
- Successful event processing.
- Duplicate event handling.
- Failed event processing.
- Retry behavior.
- Unsupported event versions.

## 10. API Testing

API tests should verify relevant:

- Request validation.
- Successful responses.
- HTTP status codes.
- Error response structure.
- Authentication.
- Authorization.
- Pagination.
- Contract compatibility.

## 11. Continuous Integration

Automated tests must run through GitHub Actions.

Failed required tests must prevent
pull request merging.

Test execution should be reproducible.

## 12. Quality Assurance

QA validates business functionality,
integration behavior, and user-facing flows.

Manual QA complements automated testing.

Developers remain responsible for
the correctness of their implementations.

## 13. Definition of Done

Testing is complete when required automated tests
are implemented and successful, critical defects
are resolved, and applicable QA validation
has been completed.

See [Code Review and Engineering Standards](code-review.md).
