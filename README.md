# Streamify

A modern streaming UI built with SvelteKit that aggregates movies and TV shows metadata from TMDB and embeds content from third-party providers.

## Features

- TMDB-powered catalog, search, and filters
- Multiple embed providers (VidSrc, VidLink, 111Movies, 2Embed)
- User auth, watchlist, and comments with moderation
- Server-rendered UI with image proxying
- Security controls: CSRF, captcha, rate limiting, CSP

## Tech Stack

- **Frontend:** SvelteKit + TypeScript + Tailwind CSS
- **Database:** Prisma + MySQL
- **Auth:** JWT + Zod validation

## Getting Started

### Prerequisites

- Node.js 18+
- pnpm
- MySQL (optional if you only browse content)

### Local Setup

1. Clone the repo and enter the directory
2. Copy `.env.example` to `.env` and fill in your values
3. Run `pnpm install`
4. Run `pnpm prisma generate` then `pnpm prisma migrate dev`
5. Run `pnpm dev` — app starts at http://localhost:5173

## Environment Variables

| Variable | Description |
|---|---|
| `DATABASE_URL` | MySQL connection string |
| `JWT_SECRET` | Secret key for JWT signing |
| `TMDB_API_KEY` | Your TMDB API key |
| `TMDB_API_URL` | TMDB base API URL |

## Scripts

| Command | Description |
|---|---|
| `pnpm dev` | Start dev server |
| `pnpm build` | Production build |
| `pnpm test` | Run tests |

## Credits

Based on the original [Streamium](https://github.com/gmonarque/streamium) project by [@gmonarque](https://github.com/gmonarque). This is a modified and rebranded version.

## License

MIT — see [LICENSE](./LICENSE) for details.

## Disclaimer

Streamify does not host any media files. All content is linked from third-party services. We are not affiliated with any provider and have no control over the content they distribute.
