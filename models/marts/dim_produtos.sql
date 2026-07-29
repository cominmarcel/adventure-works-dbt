with
    dim_produtos as (
        select *
        from {{ ref("int_dimensao_produto")}}
    )

select *
from dim_produtos