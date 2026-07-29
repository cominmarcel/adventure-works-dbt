
with 
    salesreason as (
        select *
        from {{ ref("stg_adventure_works__salesreason") }}
    ),

    transformed as (
        select
            sales_reason_id
            , name
            , reason_type
        from salesreason
    )

select *
from transformed
    