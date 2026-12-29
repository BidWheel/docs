# Git Workflow

## 1. Overview

BidWheel uses a develop-based branching strategy.

Development is performed in dedicated task branches
and integrated through pull requests.

## 2. Permanent Branches

| Branch | Purpose |
|---|---|
| main | Stable product version |
| develop | Integration of completed development tasks |

Direct pushes to permanent branches are prohibited.

Changes must be integrated through pull requests.

## 3. Git Workflow Diagram

```mermaid
flowchart TD
    DEV["develop"]:::develop
    FEATURE["feature/*"]:::feature
    FIX["fix/*"]:::feature
    REFACTOR["refactor/*"]:::feature
    PR["Pull Request"]
    CI["GitHub Actions"]
    REVIEW["Tech Lead Review"]
    APPROVAL{"Approved and CI passed?"}
    CHANGES["Address feedback"]
    SQUASH["Squash and Merge"]
    RELEASE["Release Pull Request"]
    MAIN["main"]:::main
    HOTFIX["hotfix/*"]:::hotfix
    HOTPR["Hotfix PR + Review + CI"]

    DEV --> FEATURE
    DEV --> FIX
    DEV --> REFACTOR

    FEATURE --> PR
    FIX --> PR
    REFACTOR --> PR

    PR --> CI
    PR --> REVIEW
    CI --> APPROVAL
    REVIEW --> APPROVAL

    APPROVAL -->|No| CHANGES
    CHANGES --> PR

    APPROVAL -->|Yes| SQUASH
    SQUASH --> DEV

    DEV --> RELEASE
    RELEASE -->|Tech Lead only| MAIN

    MAIN --> HOTFIX
    HOTFIX --> HOTPR
    HOTPR --> MAIN
    MAIN -.->|Synchronize hotfix changes| DEV

    classDef main fill:#166534,color:#ffffff,stroke:#22c55e
    classDef develop fill:#1e40af,color:#ffffff,stroke:#60a5fa
    classDef feature fill:#6b21a8,color:#ffffff,stroke:#a855f7
    classDef hotfix fill:#991b1b,color:#ffffff,stroke:#ef4444
```

## 4. Branch Types

| Prefix | Purpose |
|---|---|
| feature/ | New functionality |
| fix/ | Bug fixes |
| hotfix/ | Urgent stable version fixes |
| refactor/ | Code restructuring |
| docs/ | Documentation |
| chore/ | Maintenance |
| test/ | Automated tests |

## 5. Branch Naming

Format:

```text
type/username_short-description
```

Examples:

```text
feature/oshtonda_user-registration
fix/polina_notification-retry
refactor/vkolesnyk_catalog-repository
docs/oshtonda_security-architecture
```

Branch names must be descriptive and lowercase.

## 6. Development Workflow

1. Select an assigned Trello task.
2. Update the local develop branch.
3. Create a dedicated task branch.
4. Implement the required changes.
5. Add or update tests.
6. Run local quality checks.
7. Push the task branch.
8. Open a pull request targeting develop.
9. Link the corresponding Trello task.
10. Request technical lead review.
11. Address review feedback.
12. Wait for successful CI checks.
13. Merge the approved pull request.

## 7. Creating a Branch

```bash
git switch develop
git pull --ff-only origin develop
git switch -c feature/username_task-description
```

## 8. Commit Conventions

BidWheel follows Conventional Commits.

Format:

```text
type(scope): description
```

The scope is optional.

| Type | Purpose |
|---|---|
| feat | New functionality |
| fix | Bug fix |
| docs | Documentation |
| refactor | Code restructuring |
| test | Automated tests |
| chore | Maintenance |
| ci | CI/CD |
| build | Build system and dependencies |
| perf | Performance improvements |
| style | Formatting |
| revert | Reverting changes |

Examples:

```text
feat(auth): implement user registration
fix(catalog): handle invalid vehicle identifiers
docs(api): update pagination standards
test(auth): add refresh token rotation tests
ci: configure automated lint checks
```

Commit messages must be written in English.

Breaking changes must be explicitly identified.

Example:

```text
feat(api)!: change registration response structure
```

## 9. Merge Strategy

Task pull requests use Squash and Merge.

The resulting commit must follow
the Conventional Commits specification.

Pull request titles should also follow
the Conventional Commits format.

Merged task branches should be deleted.

## 10. Stable Releases

Only the technical lead is authorized
to merge release changes into main.

Stable releases must originate from reviewed
and validated development changes.

The release promotion and branch synchronization
procedure must be finalized before the first release.

## 11. Hotfixes

Urgent production fixes may originate from main.

Hotfixes require technical lead approval
and successful CI checks.

Changes introduced by a hotfix must also
be integrated into develop through a reviewed change.

## 12. Restrictions

- Do not push directly to permanent branches.
- Do not force-push permanent branches.
- Do not bypass required CI checks.
- Do not merge without approval.
- Do not commit credentials.
- Do not include unrelated changes in task branches.

## 13. Related Documents

- [Code Review Standards](code-review.md)
- [Testing Standards](testing.md)
