
with
    fct_vendas as (
        select *
        from {{ref("int_fato_vendas")}}
    )

select *
from fct_vendas