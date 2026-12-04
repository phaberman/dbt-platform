with source as (

    select * from {{ source('raw_weather', 'daily_weather') }}

),

renamed as (

    select
        city,
        latitude,
        longitude,
        cast(date as date) as weather_date,
        temperature_2m_max as temp_max_c,
        temperature_2m_min as temp_min_c,
        precipitation_sum as precipitation_mm,
        wind_speed_10m_max as wind_speed_max_kmh,
        relative_humidity_2m_mean as humidity_mean_pct,
        weather_code

    from source

)

select * from renamed
