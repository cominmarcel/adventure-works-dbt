with 
    fonte_sales_salesorderheader as (
        select *
        from {{ source("adventure_works", "sales_salesorderheader") }}
    )

    , renomeado as (
        select
            salesorderid as sales_order_id
            , customerid as customer_id
            , shiptoaddressid as ship_to_address_id
            , creditcardid as credit_card_id
            , cast(orderdate as date) as order_date
            , case
                when status = 1 then 'Em processamento'
                when status = 2 then 'Aprovado'
                when status = 3 then 'Em atraso'
                when status = 4 then 'Rejeitado'
                when status = 5 then 'Enviado'
                when status = 6 then 'Cancelado'
                else 'Desconhecido'
            end as status_descricao
            , subtotal
            , totaldue as total_due
        from fonte_sales_salesorderheader
    )

select *
from renomeado