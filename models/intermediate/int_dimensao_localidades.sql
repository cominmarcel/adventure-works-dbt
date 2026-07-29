
with
    address as (
        select * 
        from {{ ref("stg_adventure_works__address")}}
    )

    , stateprovince as (
        select *
        from {{ ref("stg_adventure_works__stateprovince")}}
    )

    , countryregion as (
        select * 
        from {{ ref("stg_adventure_works__countryregion")}}
    )

    , transformed as (
        select
            address.address_id
            , address.city
            , stateprovince.name as state_name
            , countryregion.name as country_name

        from address
        left join stateprovince 
            on  address.state_province_id = stateprovince.state_province_id
        left join countryregion
            on stateprovince.country_region_code = countryregion.country_region_code
    )

    select *
    from transformed