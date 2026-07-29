with 
    fonte_person_address as (
    select *
    from {{ source("adventure_works", "person_address")}}
)

, renomeado as (
    select
        addressid as address_id
        , city 
        , stateprovinceid as state_province_id
    from fonte_person_address
)

select *
from renomeado