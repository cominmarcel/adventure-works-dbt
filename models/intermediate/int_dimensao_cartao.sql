
with 
    creditcard as (
        select *
        from {{ ref("stg_adventure_works__creditcard") }}
    ),

    transformed as (
        select
            credit_card_id
            , card_type
        from creditcard
    )

select *
from transformed
    