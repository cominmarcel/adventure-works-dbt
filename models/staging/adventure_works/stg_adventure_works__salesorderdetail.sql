with 
    fonte_sales_salesorderdetail as (
    select *
    from {{ source("adventure_works", "sales_salesorderdetail")}}
)

, renomeado as (
    select
        salesorderdetailid as sales_order_detail_id
        , salesorderid as sales_order_id
        , orderqty as order_qty
        , productid as product_id
        , unitprice as unit_price
        , unitpricediscount as unit_price_discount
    from fonte_sales_salesorderdetail
)

select *
from renomeado