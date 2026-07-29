with 
    fonte_sales_customer as (
    select *
    from {{ source("adventure_works", "sales_customer")}}
)

, renomeado as (
    select
        customerid as customer_id
        , personid as person_id
    from fonte_sales_customer
)

select *
from renomeado