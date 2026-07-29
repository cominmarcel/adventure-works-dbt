with 
    fonte_sales_salesorderheadersalesreason as (
    select *
    from {{ source("adventure_works", "sales_salesorderheadersalesreason")}}
)

, renomeado as (
    select
        salesorderid as sales_order_id
        , salesreasonid as sales_reason_id
    from fonte_sales_salesorderheadersalesreason
)

select *
from renomeado