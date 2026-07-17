with source as (

    select * from {{ source('raw', 'geolocation') }}

),

-- data quality: the raw table has ~52 lat/lng rows per ZIP code on average.
-- we collapse to one row per ZIP by averaging the coordinates, so joins
-- to customers/sellers don't fan out and duplicate rows downstream.
deduped as (

    select
        geolocation_zip_code_prefix                               as zip_code,
        avg(geolocation_lat)                                      as latitude,
        avg(geolocation_lng)                                      as longitude,
        max(geolocation_city)                                     as city,
        max(geolocation_state)                                    as state

    from source
    group by geolocation_zip_code_prefix

)

select * from deduped