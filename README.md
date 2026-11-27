# Rybbit Self-Hosted

A self-hosted [Rybbit](https://github.com/rybbit-io/rybbit) web analytics instance behind Traefik, with optional TLS.

Rybbit runs on ClickHouse (events), Postgres (accounts and sites) and Redis (sessions). This setup uses the published images, pinned to a release.

## Quick Start

```bash
# 1. Run setup (prompts for configuration, generates the secrets)
bash script/setup.sh

# 2. Start the services
bash script/start.sh

# 3. Open BASE_URL and sign up. The first account is the admin.
# 4. Set DISABLE_SIGNUP=true in .env, then run start.sh again
```

Add a site in the dashboard. Its settings page gives the tracking script to put on your website.

## Configuration

Configuration lives in `.env`, generated from `.env.template` with [envfill](https://github.com/7PH/envfill).

| Variable | Description | Default |
|----------|-------------|---------|
| `PUBLIC_HOST` | Hostname for accessing Rybbit (required) | - |
| `PUBLIC_PORT` | Port for HTTP access | `8080` |
| `BIND_INTERFACE` | Interface to bind (`127.0.0.1` or `0.0.0.0`) | `127.0.0.1` |
| `USE_TLS` | Enable TLS via Let's Encrypt | `false` |
| `ADMIN_EMAIL` | Email for certificate expiration notices | - |
| `BASE_URL` | URL the browser uses to reach Rybbit | `https://PUBLIC_HOST` |
| `DISABLE_SIGNUP` | Block new sign-ups | `false` |
| `DISABLE_TELEMETRY` | Don't send anonymous usage stats to Rybbit | `true` |
| `MAPBOX_TOKEN` | Mapbox token for the globe view (optional) | - |
| `BETTER_AUTH_SECRET` | Session signing secret | generated |
| `CLICKHOUSE_PASSWORD`, `POSTGRES_PASSWORD`, `REDIS_PASSWORD` | Database passwords | generated |

All data lives in `data/`. Back it up.

Postgres only reads its password on first start. Changing `POSTGRES_PASSWORD` later needs a manual change in the database too.

Behind another reverse proxy that handles TLS, keep `USE_TLS=false` and point it at `PUBLIC_PORT`. Let it send bodies up to 10 MB (session replays) and pass the `Upgrade` headers.

The sign-up page stays visible with `DISABLE_SIGNUP=true`, because the published client image is built without it. The backend still refuses new accounts.

## Update

Bump the image tags in `docker-compose.yml`, then:

```bash
bash script/start.sh
```

Read the [Rybbit release notes](https://github.com/rybbit-io/rybbit/releases) first. Some releases change the ClickHouse or Postgres versions.

## Development

Run with the Traefik dashboard enabled:

```bash
bash script/dev.sh
# Dashboard available at http://localhost:8086
```

## Requirements

- Docker and Docker Compose
- Node.js (for envfill during setup)
