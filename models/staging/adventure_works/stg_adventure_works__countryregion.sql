with 
    fonte_person_countryregion as (
    select *
    from {{ source("adventure_works", "person_countryregion")}}
)

, renomeado as (
    select
        countryregioncode as country_region_code
        , name
    from fonte_person_countryregion
    where countryregioncode is not null
)

select *
from renomeado