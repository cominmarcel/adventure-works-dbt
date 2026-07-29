with 
    fonte_sales_salesreason as (
    select *
    from {{ source("adventure_works", "sales_salesreason")}}
)

, renomeado as (
    select
        salesreasonid as sales_reason_id
        , name
        , reasontype as reason_type
    from fonte_sales_salesreason
)

select *
from renomeado