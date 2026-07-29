with 
    fonte_person_person as (
    select *
    from {{ source("adventure_works", "person_person")}}
)

, renomeado as (
    select
        businessentityid as business_entity_id
        , firstname as first_name
        , middlename as middle_name
        , lastname as last_name
        , concat_ws(' ', first_name, middle_name, last_name) as full_name
    from fonte_person_person
)

select *
from renomeado