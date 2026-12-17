-- Sample data for CI only. The numbers are invented, not real weather.
-- It recreates the table that dlt builds in production, so dbt has a source to read.

create schema if not exists raw_weather;

create table raw_weather.daily_weather (
    city text,
    latitude double precision,
    longitude double precision,
    "date" date,
    temperature_2m_max double precision,
    temperature_2m_min double precision,
    precipitation_sum double precision,
    wind_speed_10m_max double precision,
    relative_humidity_2m_mean double precision,
    weather_code bigint,
    _dlt_load_id text,
    _dlt_id text
);

insert into raw_weather.daily_weather values
    ('shanghai', 31.2304, 121.4737, '2026-01-01', 9.5, 3.1, 0.0, 18.2, 62.0, 3, '1767225600.0', 'ci-row-1'),
    ('shanghai', 31.2304, 121.4737, '2026-01-02', 11.0, 4.4, 1.2, 22.5, 71.5, 61, '1767225600.0', 'ci-row-2'),
    ('shanghai', 31.2304, 121.4737, '2026-01-03', 7.8, 2.0, 0.0, 15.0, 55.0, 0, '1767225600.0', 'ci-row-3'),
    ('atlanta', 33.749, -84.388, '2026-01-01', 12.4, 1.6, 0.0, 14.8, 58.0, 1, '1767225600.0', 'ci-row-4'),
    ('atlanta', 33.749, -84.388, '2026-01-02', 15.1, 6.3, 4.5, 25.9, 83.0, 63, '1767225600.0', 'ci-row-5'),
    ('atlanta', 33.749, -84.388, '2026-01-03', 10.2, 0.9, 0.0, 12.1, 49.5, 2, '1767225600.0', 'ci-row-6');
