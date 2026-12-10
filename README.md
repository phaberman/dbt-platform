# dbt-platform

dbt models for my self-hosted data platform. Ingestion and orchestration live in
[data-platform](https://github.com/phaberman/data-platform): Dagster loads raw
data with dlt into Postgres, then runs `dbt build` on this project as part of
the same nightly job, with every dbt test reported as a Dagster asset check.

## Models

| Layer | Model | Materialized |
|---|---|---|
| Source | `raw_weather.daily_weather` (Open-Meteo, loaded by dlt) | — |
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

## Versions

dbt-core 1.12.8, dbt-postgres 1.11.0, dbt_utils 1.4.2 (pinned in
`data-platform/requirements.txt` and `package-lock.yml`).
