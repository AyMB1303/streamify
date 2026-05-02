# Security Policy

## Reporting a Vulnerability

If you find a security vulnerability in Streamify, please open a private GitHub issue or reach out directly. All reports will be reviewed and addressed promptly.

Include in your report:
- Description of the vulnerability
- Steps to reproduce
- Potential impact
- Suggested fix (if any)

## Security Measures

### Authentication
- JWT-based session management
- Secure password hashing with bcrypt
- Rate limiting on login and register endpoints
- Secure token-based password reset

### Data Protection
- Input validation and sanitization with Zod
- XSS protection via DOMPurify
- CSRF protection
- SQL injection prevention through Prisma ORM

### API Security
- Rate limiting on sensitive routes
- Strict request validation
- Secure, non-leaking error handling

## Developer Guidelines

- Always hash passwords with bcrypt
- Never log sensitive data
- Use environment variables for all secrets
- Validate and sanitize all user-facing input
- Avoid leaking information in error messages

## Known Issues

No known security issues at this time.
