# Streamify

A modern streaming UI built with SvelteKit that aggregates movies and TV shows metadata from TMDB and embeds content from third-party providers.

<p>
  <img src="./screenshots/screenshot1.png" width="320" alt="Streamify screenshot 1" />
  <img src="./screenshots/screenshot2.png" width="320" alt="Streamify screenshot 2" />
  <img src="./screenshots/screenshot3.png" width="320" alt="Streamify screenshot 3" />
</p>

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

1. Clone the repo:
```bash
git clone https://github.com/aymen/streamify.git
cd streamify
```

2. Configure environment:
```bash
cp .env.example .env
```

3. Install dependencies:
```bash
pnpm install
```

4. (Optional) Set up the database:
```bash
pnpm prisma generate
pnpm prisma migrate dev
```

5. Start the dev server:
```bash
pnpm dev
```

App runs at http://localhost:5173

## Docker

1. Set required environment variables:
   - `JWT_SECRET`
   - `TMDB_API_KEY`
   - `MYSQL_PASSWORD`
   - `MYSQL_ROOT_PASSWORD`

2. Start with Docker Compose:
```bash
docker compose up --build
```

3. Run migrations:
```bash
docker compose exec web pnpm prisma migrate dev
```

## Environment Variables

See `.env.example` for all available options. Key variables:

| Variable | Description |
|---|---|
| `DATABASE_URL` | MySQL connection string |
| `JWT_SECRET` | Secret key for JWT signing |
| `TMDB_API_KEY` | Your TMDB API key |
| `TMDB_API_URL` | TMDB base API URL |
| `VIDSRC_BASE_URL` | VidSrc embed base URL |
| `VIDLINK_BASE_URL` | VidLink embed base URL |

## Scripts

| Command | Description |
|---|---|
| `pnpm dev` | Start dev server |
| `pnpm build` | Production build |
| `pnpm test` | Run tests |
| `pnpm check` | Type checking |

## Project Structure

```
streamify/
├── src/
│   ├── lib/
│   │   ├── components/   # Svelte UI components
│   │   ├── server/       # Server-only logic (auth, Prisma, middleware)
│   │   └── services/     # Client + shared services
│   └── routes/           # SvelteKit file-based routing + API
├── prisma/
│   └── schema.prisma     # Database schema
└── static/               # Static assets
```

## License

MIT — see [LICENSE](./LICENSE) for details.

## Disclaimer

This project embeds third-party content and does not host any media files. Use it only with properly licensed content and in compliance with applicable laws. Provided as-is without any warranty.
