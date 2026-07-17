with source as (

    select * from {{ source('raw', 'order_reviews') }}

),

renamed as (

    select
        review_id,
        order_id,
        review_score,
        review_comment_title                                      as review_title,
        review_comment_message                                    as review_text,
        review_creation_date                                      as review_requested_at,
        review_answer_timestamp                                   as review_submitted_at

    from source

    -- data quality: review_score must be a valid 1-5 rating
    where review_score between 1 and 5

)

select * from renamed