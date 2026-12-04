select distinct
    city,
    latitude,
    longitude

from {{ ref('stg_weather__daily_weather') }}
