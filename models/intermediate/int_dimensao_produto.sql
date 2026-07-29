
with 
    product as (
        select *
        from {{ ref("stg_adventure_works__product") }}
    ),

    transformed as (
        select
            product_id
            , name
            , product_number
        from product
    )

select *
from transformed
    