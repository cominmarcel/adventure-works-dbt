
with 
    salesorderheader as (
        select *
        from {{ ref("stg_adventure_works__salesorderheader")}}
    )

    , salesorderdetail as (
        select *
        from {{ ref("stg_adventure_works__salesorderdetail")}}
    )

    , transformed as (
        select
            -- Chaves primarias 
            salesorderdetail.sales_order_detail_id
            , salesorderheader.sales_order_id
            -- Chaves Estrangeiras (para ligar as dimensões)
            , salesorderheader.customer_id
            , salesorderheader.ship_to_address_id
            , salesorderheader.credit_card_id
            , salesorderdetail.product_id
            -- Informações do pedido
            , salesorderheader.order_date
            , salesorderheader.status_descricao
            -- Metricas originais
            , salesorderdetail.order_qty
            , salesorderdetail.unit_price
            , salesorderdetail.unit_price_discount

            -- Metricas Calculadas (Regras de Negócio)
            -- Bruto = Preço * Quantidade
            , (salesorderdetail.unit_price * salesorderdetail.order_qty) as valor_total_bruto

            -- Liquido = (Preço * Quantidade) - Desconto
            , ((salesorderdetail.unit_price * salesorderdetail.order_qty) * (1 - salesorderdetail.unit_price_discount)) as valor_total_liquido

            from salesorderheader
            inner join salesorderdetail
                on salesorderheader.sales_order_id = salesorderdetail.sales_order_id
    )

    select *
    from transformed
    