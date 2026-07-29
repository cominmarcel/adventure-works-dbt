with 
    fonte_person_stateprovince as (
    select *
    from {{ source("adventure_works", "person_stateprovince")}}
)

, renomeado as (
    select
        stateprovinceid as state_province_id
        , name 
        , countryregioncode as country_region_code
    from fonte_person_stateprovince
)

select *
from renomeado