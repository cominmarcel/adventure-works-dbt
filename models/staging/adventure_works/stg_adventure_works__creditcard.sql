with 
    fonte_sales_creditcard as (
    select *
    from {{ source("adventure_works", "sales_creditcard")}}
)

, renomeado as (
    select
        creditcardid as credit_card_id
        , cardtype as card_type
    from fonte_sales_creditcard
)

select *
from renomeado