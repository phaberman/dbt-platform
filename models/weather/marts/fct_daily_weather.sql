select
    city,
    weather_date,
    temp_max_c,
    temp_min_c,
    (temp_max_c + temp_min_c) / 2.0 as temp_avg_c,
    precipitation_mm,
    wind_speed_max_kmh,
    humidity_mean_pct,
    weather_code

from {{ ref('stg_weather__daily_weather') }}
