# dbt-platform

[![dbt CI](https://github.com/phaberman/dbt-platform/actions/workflows/ci.yml/badge.svg)](https://github.com/phaberman/dbt-platform/actions/workflows/ci.yml)

dbt models for my self-hosted data platform. Ingestion and orchestration live in
[data-platform](https://github.com/phaberman/data-platform): Dagster loads raw
data with dlt into Postgres, then runs `dbt build` on this project as part of
the same nightly job, with every dbt test reported as a Dagster asset check.

## Models

| Layer | Model | Materialized |
|---|---|---|
| Source | `raw_weather.daily_weather` (Open-Meteo, loaded by dlt) | — |
| Seed | `wmo_weather_codes` (WMO code labels and groups) | table |
| Staging | `stg_weather__daily_weather` | view |
| Marts | `dim_location`, `fct_daily_weather` | table |

Everything builds into the `analytics` schema. Models are organized as
`models/<domain>/staging` and `models/<domain>/marts`; each domain folder sets
its Dagster group in `dbt_project.yml`.

## Environment variables

`profiles.yml` is committed and contains no secrets. It reads:

| Variable | Required | Default | Purpose |
|---|---|---|---|
| `WAREHOUSE_DB_PASSWORD` | yes | none | Password of the `warehouse` Postgres role. dbt fails if it's missing. |
| `DBT_HOST` | no | `postgres` | Postgres host. The default is the Compose service name. |

In production both come from the `data-platform` containers (see its
`.env.example`).

## Running by hand

On the server, inside the Dagster container (the project is mounted at
`/opt/dagster/dbt`):

```bash
docker exec -w /opt/dagster/dbt dagster-webserver dbt build
```

Other useful commands: `dbt parse`, `dbt source freshness`, `dbt debug`, `dbt deps`.
Normally Dagster runs `dbt build` itself, so manual runs are for debugging.

## CI

Every pull request to `main` runs two checks (`.github/workflows/ci.yml`), and
both must pass before merging:

- **dbt-build**: starts a throwaway Postgres 17 inside the GitHub job, loads six
  invented rows (`ci/seed_raw_weather.sql`), and runs `dbt build --target ci`
  (all models and tests). No secrets are needed: the `ci` target in
  `profiles.yml` points at that throwaway database.
- **lint**: runs sqlfluff on `models/` with the settings in `.sqlfluff`
  (Postgres dialect, jinja templater). Run it locally with `sqlfluff lint models`.

The checks run again on `main` after each merge.

## Versions

dbt-core 1.12.8, dbt-postgres 1.11.0, dbt_utils 1.4.2 (pinned in
`data-platform/requirements.txt` and `package-lock.yml`). CI installs the same
dbt versions plus sqlfluff 4.6.1 from `requirements-ci.txt`, which must match
the production pins.
