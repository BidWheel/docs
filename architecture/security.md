# Security Architecture

## 1. Overview

BidWheel follows a defense-in-depth security architecture.

Security is enforced at the API Gateway, microservice,
database, and infrastructure levels.

The main security principles are:

- Least privilege.
- Defense in depth.
- Secure by default.
- Centralized identity management.
- Distributed authorization enforcement.
- Separation of responsibilities.
- Explicit trust boundaries.

## 2. Authentication

The Identity Service is responsible for:

- User registration.
- User authentication.
- Credential management.
- Token issuance.
- Session management.
- Email verification.
- Password recovery.
- External identity provider integration.

BidWheel uses JWT access tokens and opaque refresh tokens.

### 2.1 Access Tokens

| Property | Value |
|---|---|
| Format | JWT |
| Signing algorithm | RS256 |
| Lifetime | 15 minutes |
| Transport | Authorization: Bearer |
| Client storage | Application memory |
| Server storage | Not required |

Access tokens contain the identity and authorization
context required by protected API endpoints.

Recommended claims:

| Claim | Description |
|---|---|
| iss | Token issuer |
| sub | User identifier |
| aud | Intended audience |
| exp | Expiration time |
| iat | Issued-at timestamp |
| jti | Unique token identifier |
| sid | Session identifier |
| role | User role |

User identifiers and token identifiers use UUID v7.

JWT payloads must not contain passwords, credentials,
or unnecessary personal information.

### 2.2 Refresh Tokens

| Property | Value |
|---|---|
| Format | Opaque random token |
| Absolute session lifetime | 30 days |
| Inactivity timeout | 7 days |
| Client storage | HttpOnly Cookie |
| Server storage | SHA-256 hash |
| Rotation | Enabled |

Refresh tokens must be generated using a cryptographically
secure random number generator with at least 256 bits
of randomness.

Refresh tokens must not be stored in plaintext.

Every successful token refresh must:

1. Validate the existing refresh token.
2. Validate the associated session.
3. Invalidate the previous refresh token.
4. Generate a new refresh token.
5. Issue a new access token.
6. Persist the updated session state.

Token rotation must be performed atomically.

Reuse of an invalidated refresh token must revoke
the associated session and refresh token family.

Previously used token hashes must be retained for
the lifetime of the token family to detect reuse.

The frontend must coordinate token refresh requests
to prevent concurrent refresh attempts.

Background refresh operations must not indefinitely
extend inactive sessions.

## 3. JWT Signing and Key Management

BidWheel uses asymmetric JWT signing with RS256.

The Identity Service owns the private signing key.

The API Gateway and microservices verify tokens using
public keys distributed through a trusted JWKS endpoint.

Rules:

- Private keys must never be shared with other services.
- Private keys must never be committed to Git.
- Tokens must include a key identifier (`kid`).
- Services should cache public keys.
- Signing key rotation must be supported.
- Previous public keys must remain available until
  tokens signed with them expire.
- JWKS endpoints must not expose private key material.

Token validation must include:

- Signature validation.
- Signing algorithm validation.
- Issuer validation.
- Audience validation.
- Expiration validation.
- Token type validation.

User tokens and service tokens must have distinct
validation rules.

Tokens with invalid signatures, unsupported algorithms,
or unexpected claims must be rejected.

## 4. Authentication Flow

```mermaid
sequenceDiagram
    participant F as Frontend
    participant G as API Gateway
    participant I as Identity Service
    participant DB as Identity Database

    F->>G: Login request
    G->>I: Forward credentials
    I->>DB: Retrieve user credentials
    DB-->>I: User and password hash
    I->>I: Verify password
    I->>I: Generate tokens
    I->>DB: Store hashed refresh token
    I-->>G: Access token + refresh cookie
    G-->>F: Authentication response
```

### Protected API Request

```mermaid
sequenceDiagram
    participant F as Frontend
    participant G as API Gateway
    participant S as Domain Service

    F->>G: Request with Access Token
    G->>G: Validate JWT
    G->>S: Forward request and JWT
    S->>S: Validate JWT
    S->>S: Check permissions and resource ownership
    S-->>G: Response
    G-->>F: Response
```

## 5. Password Security

Passwords are hashed using Argon2id.

Password hashes are stored exclusively within
the Identity Service database.

Password requirements:

- Minimum length: 15 characters.
- Maximum length: 128 characters.
- Spaces and special characters are allowed.
- Common and compromised passwords must be rejected.
- Passwords must not be silently truncated.

Each password must use an independently generated
cryptographically secure salt.

Argon2id parameters must be configured according
to OWASP recommendations and benchmarked against
the deployment environment.

Plaintext passwords must never be:

- Stored in databases.
- Written to logs.
- Published through RabbitMQ.
- Returned in API responses.
- Shared between microservices.

## 6. Authorization

BidWheel uses Role-Based Access Control (RBAC)
combined with resource-level authorization.

### 6.1 User Roles

| Role | Description |
|---|---|
| BUYER | Registered vehicle buyer |
| DEALER | Dealership representative |
| ADMIN | Platform administrator |

Administrator accounts must be provisioned manually.

Public registration must never allow users to assign
administrative privileges to themselves.

### 6.2 Dealer Authorization

Dealer status is independent of the assigned user role.

| Status | Marketplace access |
|---|---|
| PENDING_APPROVAL | Restricted |
| ACTIVE | Allowed |
| REJECTED | Restricted |
| BLOCKED | Restricted |

Only active dealers are authorized to access buyer
requests and submit dealership offers.

Dealer status must be verified against current
Identity Service data for restricted operations.

Dealer status stored in a JWT must not be treated
as the authoritative source of current account state.

### 6.3 Resource-Level Authorization

Each microservice is responsible for authorization
within its own business domain.

Examples:

- Buyers can modify only their own purchase requests.
- Dealers can modify only their own offers.
- Users can modify only their own account information.
- Administrative operations require ADMIN privileges.

The API Gateway performs initial authentication
and access checks.

The destination microservice performs final
authorization and resource ownership validation.

Frontend access restrictions must never replace
server-side authorization.

## 7. Service-to-Service Authentication

Internal REST communication supports two
authentication contexts.

### User Context

When a service performs an operation on behalf
of an authenticated user, the original user access
token may be forwarded to an authorized service.

The receiving service must validate the token
and enforce its own authorization rules.

### Service Context

Autonomous service operations use dedicated
service JWTs.

Each microservice has an independent service identity.

Service JWTs are issued by the Identity Service
after validating the calling service credentials.

Service tokens must:

- Be short-lived.
- Identify the calling service.
- Specify the intended destination service.
- Contain only required permissions.
- Be distinguishable from user access tokens.

Service JWTs must not automatically grant
administrative user privileges.

Each service maintains its own authorization rules
for incoming service requests.

Internal network access alone must not be considered
proof of service identity.

## 8. Session Management

User sessions are stored in the Identity database.

Session records should contain:

- Session identifier.
- User identifier.
- Refresh token hash.
- Token family identifier.
- Creation timestamp.
- Last activity timestamp.
- Expiration timestamp.
- Revocation timestamp.

Sessions must be revocable.

Logout revokes the associated refresh session.

Password changes and password resets revoke
all existing user refresh sessions.

Account blocking and deletion revoke applicable sessions.

Already issued access tokens may remain valid
until their expiration.

Operations requiring immediate revocation enforcement
must verify the current user or session state
through the Identity Service.

Redis is not required for initial session management.

## 9. Email Verification

Email verification uses cryptographically secure,
single-use tokens.

| Property | Value |
|---|---|
| Lifetime | 24 hours |
| Usage | Single-use |
| Storage | Token hash |

Unverified buyers cannot create purchase requests.

Unverified dealers cannot submit dealership profiles
for administrative approval.

Verification tokens must be invalidated after
successful verification or replacement.

The Identity Service owns the email verification logic.

The Notification Service is responsible for email delivery.

## 10. Password Recovery

Password recovery is performed through email.

| Property | Value |
|---|---|
| Lifetime | 15 minutes |
| Usage | Single-use |
| Storage | Token hash |

Password recovery must:

- Use cryptographically secure random tokens.
- Prevent account enumeration.
- Enforce rate limits.
- Invalidate previously issued reset tokens.
- Invalidate tokens after successful password reset.
- Revoke existing user refresh sessions.

Password reset URLs must use trusted frontend domains.

## 11. External Authentication

BidWheel supports authentication through Google.

Google authentication uses:

- OpenID Connect.
- Authorization Code Flow.
- PKCE with S256.
- State and nonce validation.

The Identity Service is responsible for validating
external identity tokens.

Google accounts are identified by their stable
provider-specific subject identifier (`sub`).

External authentication must not create duplicate
BidWheel accounts.

Existing accounts with matching email addresses
must be linked only after verifying ownership
of the existing account.

Following successful Google authentication,
the Identity Service issues native BidWheel tokens.

Google tokens must not be used directly to
authenticate requests to BidWheel microservices.

## 12. API Security

Protected endpoints require a valid access token.

HTTP status codes:

| Status | Meaning |
|---|---|
| 401 | Authentication is missing or invalid |
| 403 | Access to the requested operation is denied |
| 429 | Rate limit exceeded |

Error responses follow RFC 9457.

API security requirements:

- Request validation.
- Input sanitization where applicable.
- Parameterized database queries.
- Request size limits.
- Rate limiting.
- Explicit CORS configuration.
- Protection against account enumeration.

Authentication endpoints must return generic
error messages for invalid credentials.

Rate limiting is enforced at the API Gateway
and at sensitive Identity Service endpoints.

## 13. Browser Security

Refresh tokens are transported using cookies.

Refresh cookies must use:

- HttpOnly.
- Secure in HTTPS environments.
- SameSite=Lax by default.
- Restricted path.
- Host-only scope where possible.

Cookie-authenticated state-changing endpoints
must implement appropriate CSRF protection.

Access tokens should remain in application memory.

Authentication tokens must not be stored in
localStorage or sessionStorage.

CORS must use an explicit list of trusted origins.

Wildcard origins must not be used together
with credentialed requests.

## 14. Database Security

Each microservice owns its database.

Database security rules:

- Dedicated database credentials per service.
- No direct access to other service databases.
- No superuser credentials in application configuration.
- Parameterized SQL queries.
- Restricted network access.
- Secure handling of backups.
- Environment-specific credentials.

Database migrations must be maintained by
the responsible microservice.

## 15. Message Broker Security

RabbitMQ communication follows least-privilege
access principles.

Each microservice should use dedicated
RabbitMQ credentials.

Services must receive only the permissions
required for their exchanges and queues.

Message payloads must not contain unnecessary
personal information or reusable credentials.

All received messages must be validated against
their corresponding event contracts.

Message consumers must not blindly trust
authorization information received through events.

Sensitive notification delivery messages must be
restricted to authorized recipients.

## 16. Infrastructure Security

Infrastructure is containerized using Docker.

Security requirements:

- Internal services must not expose unnecessary ports.
- Databases and RabbitMQ must not be publicly accessible.
- Shared environments must use HTTPS.
- Containers should run as non-root users where possible.
- Images and dependencies must be regularly updated.
- Secrets must not be embedded into container images.
- Credentials must be isolated between environments.

Network isolation does not replace authentication
or authorization.

## 17. Secret Management

Secrets are provided through environment variables
or protected runtime secret files.

Examples include:

- Database passwords.
- RabbitMQ credentials.
- Service authentication credentials.
- JWT private signing keys.
- External API credentials.
- Google OAuth credentials.

Secrets must never be:

- Committed to Git.
- Included in Docker images.
- Exposed in API responses.
- Written to application logs.
- Included in public documentation.

Local configuration uses `.env` files.

Repositories must provide safe `.env.example` files.

CI/CD uses GitHub Actions Secrets where applicable.

## 18. Security Logging

Security-related operations must be logged.

Examples:

- Successful and failed authentication attempts.
- Session revocation.
- Refresh token reuse detection.
- Password changes.
- Password reset operations.
- Account blocking.
- Role changes.
- Dealer approval and rejection.
- Failed authorization attempts.

Security logs should include timestamps, relevant
identifiers, and correlation IDs.

Logs must never contain passwords, raw tokens,
private keys, or unnecessary personal information.

Administrative audit logs must be protected
against unauthorized modification.

## 19. Security Testing

Each microservice must include tests for:

- Missing authentication.
- Invalid authentication.
- Expired access tokens.
- Invalid token audiences.
- Insufficient permissions.
- Unauthorized resource access.
- Input validation.
- Relevant business authorization rules.

The Identity Service must additionally test:

- Password hashing.
- Refresh token rotation.
- Refresh token reuse detection.
- Session revocation.
- Password reset token expiration.
- Email verification token expiration.
- Account linking.
- Login rate limiting.

## 20. Future Security Improvements

The following improvements are outside
the initial MVP scope:

- Multi-Factor Authentication.
- Dedicated secrets management infrastructure.
- Mutual TLS between microservices.
- Centralized security monitoring.

These improvements may be introduced based
on project requirements and operational needs.

Redis is not required for the initial architecture.

## 21. References

- OWASP Authentication Cheat Sheet
- OWASP Password Storage Cheat Sheet
- OWASP Session Management Cheat Sheet
- OWASP Forgot Password Cheat Sheet
- RFC 7519 — JSON Web Token (JWT)
- RFC 7517 — JSON Web Key (JWK)
- RFC 8725 — JWT Best Current Practices
- RFC 9700 — OAuth 2.0 Security Best Current Practice
- RFC 9457 — Problem Details for HTTP APIs