with source as (

    select * from {{ source('raw', 'orders') }}

),

renamed as (

    select
        order_id,
        customer_id,
        order_status,

        -- timestamps, renamed for clarity
        order_purchase_timestamp                                  as purchased_at,
        order_approved_at                                         as approved_at,
        order_delivered_carrier_date                              as shipped_at,
        order_delivered_customer_date                             as delivered_at,
        order_estimated_delivery_date                              as estimated_delivery_at,

        -- derived columns
        datediff(
            'day',
            order_purchase_timestamp,
            order_delivered_customer_date
        )                                                          as delivery_days,

        case
            when order_delivered_customer_date is null then null
            when order_delivered_customer_date <= order_estimated_delivery_date
                then true
            else false
        end                                                        as is_on_time

    from source

    -- data quality: pre-2017 data is sparse and unreliable, so we filter it out
    where order_purchase_timestamp >= '2017-01-01'

)

select * from renamed