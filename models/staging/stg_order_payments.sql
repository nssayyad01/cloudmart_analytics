with source as (

    select * from {{ source('raw', 'order_payments') }}

),

renamed as (

    select
        order_id,
        payment_sequential,
        payment_type,
        payment_installments,
        payment_value

    from source

    -- data quality: drop zero-value payment rows, these are not real transactions
    where payment_value > 0

)

select * from renamed