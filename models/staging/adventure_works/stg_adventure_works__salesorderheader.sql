with 
    fonte_sales_salesorderheader as (
    select *
    from {{ source("adventure_works", "sales_salesorderheader")}}
)

, renomeado as (
    select
        salesorderid as sales_order_id
        , customerid as customer_id
        , shiptoaddressid as ship_to_address_id
        , creditcardid as credit_card_id
        , cast(orderdate as date) as order_date
        , status as status
        , subtotal
        , totaldue as total_due
    from fonte_sales_salesorderheader
)

select *
from renomeado