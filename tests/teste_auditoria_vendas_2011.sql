/*
    Este teste garante que as vendas brutas do ano de 2011 
    batem exatamente com o valor auditado pela contabilidade ($12.646.112,16).
    Atende ao requisito especial do CEO Carlos Silveira.
*/

with
    soma_vendas_2011 as (
        select
            extract(year from order_date) as ano,
            sum(valor_total_bruto) as total_bruto
        from {{ ref('fct_vendas') }}
        where extract(year from order_date) = 2011
        group by 1
    )

select *
from soma_vendas_2011
where 
    total_bruto not between 12646112.11 and 12646112.21