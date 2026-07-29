
with 
    salesorderheader as (
        select *
        from {{ ref("stg_adventure_works__salesorderheader") }}
    ),

    salesorderheadersalesreason (
        select *
        from {{ ref("stg_adventure_works__salesorderheadersalesreason") }}
    ),

transformed as (
    select 
        salesorderheader.sales_order_id
        , salesorderheadersalesreason.sales_reason_id
    from salesorderheader
    inner join salesorderheadersalesreason
        on salesorderheader.sales_order_id = salesorderheadersalesreason.sales_order_id
)

select *
from transformed
    