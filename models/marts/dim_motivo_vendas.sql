with 
    dim_motivo_vendas as (
        select *
        from {{ ref("int_dimensao_motivo_venda")}}
    )

select *
from dim_motivo_vendas