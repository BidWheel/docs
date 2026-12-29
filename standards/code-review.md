# Code Review and Engineering Standards

## 1. Overview

Code review is mandatory for changes integrated
into protected branches.

The purpose of code review is to improve
software quality and support developer growth.

## 2. Pull Request Requirements

Every pull request must contain:

- A descriptive title.
- A summary of introduced changes.
- A link to the corresponding Trello task.
- Testing information.
- Related API or event contract changes.
- Relevant database migration changes.
- Relevant configuration changes.

Screenshots should be included when
the user interface is affected.

## 3. Approval Requirements

Technical lead approval is mandatory.

Developers are encouraged to additionally review
each other's pull requests.

Material changes introduced after approval
require renewed review.

## 4. Merge Requirements

Pull requests may be merged only when:

- Technical lead approval is present.
- Required CI checks are successful.
- Blocking review comments are resolved.
- Required tests are included.
- Related repository dependencies are coordinated.

## 5. Review Checklist

Reviewers should verify:

- Functional correctness.
- Business requirements.
- Architecture compliance.
- Security considerations.
- Code readability.
- Error handling.
- Test quality.
- Database migrations.
- API and event compatibility.
- Unnecessary complexity.

## 6. Review Communication

Feedback must remain respectful,
specific, and constructive.

| Label | Meaning |
|---|---|
| blocking | Must be addressed before merging |
| suggestion | Recommended improvement |
| question | Requires clarification |
| nitpick | Minor optional improvement |
| praise | Positive feedback |

Developers are encouraged to ask questions
and explain technical reasoning.

## 7. Pull Request Scope

Pull requests should be focused on a single task.

Unrelated refactoring should be submitted
through a separate pull request.

## 8. General Code Standards

All services must prioritize readability,
maintainability, correctness, and consistency.

- Use descriptive names.
- Use English for source code and identifiers.
- Follow language-specific conventions.
- Avoid unnecessary abstractions.
- Avoid premature optimization.
- Handle errors explicitly.
- Keep business logic independent of transport details.

## 9. Language-Specific Tools

| Language | Recommended Tools |
|---|---|
| Go | gofmt, go vet, golangci-lint |
| TypeScript | ESLint, Prettier |
| Python | Ruff |

Exact tool versions and configurations
are maintained by individual repositories.

## 10. Continuous Integration

Every code repository must implement
automated quality checks using GitHub Actions.

Required checks:

- Formatting verification.
- Linting.
- Build or language-appropriate validation.
- Automated tests.

CI formatting checks must not silently modify
committed source code.

Failed required checks must block merging.

## 11. Contract Changes

API and event contracts may be developed
in parallel with service implementations.

Related pull requests must be linked.

Breaking changes require explicit review
and coordinated integration.

## 12. Database Migrations

Database schema changes must use
versioned migration files.

Services own their database migrations.

Rules:

- Do not manually modify shared environment schemas.
- Do not use automatic ORM schema synchronization
  in shared environments.
- Do not modify previously applied migrations.
- Review destructive schema changes carefully.
- Define a recovery strategy for risky migrations.

## 13. Configuration and Dependencies

- Validate required configuration during startup.
- Maintain safe .env.example files.
- Keep credentials outside version control.
- Select dependencies intentionally.
- Commit dependency lock files where applicable.
- Maintain reproducible application builds.

## 14. Definition of Done

A task is complete when all applicable
requirements below have been satisfied.

### Implementation

- [ ] Business requirements are satisfied.
- [ ] Acceptance criteria are satisfied.
- [ ] Architecture standards are followed.
- [ ] Critical business logic is tested.

### Documentation

- [ ] Relevant documentation is updated.
- [ ] Required contracts are updated.
- [ ] Required database migrations are included.
- [ ] Configuration examples are updated.

### Quality Checks

- [ ] Formatting checks pass.
- [ ] Lint checks pass.
- [ ] Build or application validation passes.
- [ ] Automated tests pass.
- [ ] No credentials are committed.

### Integration

- [ ] Pull request is linked to Trello.
- [ ] Technical lead approval is received.
- [ ] Blocking comments are resolved.
- [ ] Required CI checks are successful.
- [ ] Pull request is merged.

### Quality Assurance

When QA validation is required:

- [ ] Functionality is tested.
- [ ] Acceptance criteria are verified.
- [ ] Blocking defects are resolved.

## 15. Task Completion

A task may be moved to Done when:

1. Implementation is completed.
2. Code review is approved.
3. CI checks are successful.
4. Changes are merged.
5. Required QA validation is completed.

A completed development task does not
automatically indicate production readiness.
