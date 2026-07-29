
with 
    customer as (
        select *
        from {{ ref("stg_adventure_works__customer")}}
    )

    , person as (
        select *
        from {{ ref("stg_adventure_works__person")}}
    )

    , transformed as (
        select
            customer.customer_id
            , customer.person_id
            , coalesce(person.full_name, 'Loja Parceira') as full_name
        from customer
        left join person
            on customer.person_id = person.business_entity_id
    )

    select *
    from transformed
    