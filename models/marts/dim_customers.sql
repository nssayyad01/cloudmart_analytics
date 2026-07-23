with customers as (

    select * from {{ ref('stg_customers') }}

),

geolocation as (

    select * from {{ ref('stg_geolocation') }}

),

final as (

    select
        c.customer_id,
        c.customer_unique_id,
        c.city,
        c.state,
        c.zip_code,
        g.latitude,
        g.longitude

    from customers c
    left join geolocation g
        on c.zip_code = g.zip_code

)

select * from final