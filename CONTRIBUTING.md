# Contributing to Streamify

Thanks for your interest in contributing! Here's how to get started.

## Getting Started

1. Fork the repository
2. Clone your fork:
   ```bash
   git clone https://github.com/aymen/streamify.git
   ```
3. Create a feature branch:
   ```bash
   git checkout -b feature/your-feature-name
   ```
4. Copy `.env.example` to `.env` and fill in your values
5. Install dependencies: `pnpm install`
6. Initialize the database: `pnpm prisma migrate dev`
7. Start the dev server: `pnpm dev`

## Code Guidelines

- Use TypeScript for type safety
- Follow existing code style and formatting
- Use clear, descriptive variable and function names
- Keep functions small and focused
- Comment only when explaining complex logic

## Commit Messages

Use clear, imperative messages referencing issues when applicable:

```
Add password strength validation
Fix rate limiting on login endpoint
Update media card UI component
```

## Pull Requests

1. Sync your branch with the latest `main`
2. Make sure all tests pass
3. Update docs if needed
4. Open a PR with a clear description and linked issues

## Security

- Never commit sensitive data or API keys
- Use environment variables for secrets
- Validate and sanitize all user input
- Implement rate limiting on new endpoints
- Follow the guidelines in [SECURITY.md](./SECURITY.md)

## Questions?

Open a discussion or issue in the repo. Feedback and suggestions are always welcome.
