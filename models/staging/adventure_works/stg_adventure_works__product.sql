with 
    fonte_production_product as (
    select *
    from {{ source("adventure_works", "production_product")}}
)

, renomeado as (
    select
        productid as product_id
        , name
        , productnumber as product_number
    from fonte_production_product
)

select *
from renomeado