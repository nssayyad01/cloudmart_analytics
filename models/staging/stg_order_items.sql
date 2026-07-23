with source as (

    select * from {{ source('raw', 'order_items') }}

),

renamed as (

    select
        order_id,
        order_item_id,
        product_id,
        seller_id,
        shipping_limit_date,
        price,
        freight_value,

        -- derived column: total cost of this line item including freight
        price + freight_value                                     as total_item_value

    from source

)

select * from renamed