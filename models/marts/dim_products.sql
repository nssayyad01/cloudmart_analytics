with products as (

    select * from {{ ref('int_products_translated') }}

),

final as (

    select
        product_id,
        category,
        product_weight_g,
        product_length_cm,
        product_height_cm,
        product_width_cm,
        product_photos_qty

    from products

)

select * from final