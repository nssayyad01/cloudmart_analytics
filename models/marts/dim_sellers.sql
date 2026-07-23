with sellers as (

    select * from {{ ref('stg_sellers') }}

),

geolocation as (

    select * from {{ ref('stg_geolocation') }}

),

final as (

    select
        s.seller_id,
        s.city,
        s.state,
        s.zip_code,
        g.latitude,
        g.longitude

    from sellers s
    left join geolocation g
        on s.zip_code = g.zip_code

)

select * from final