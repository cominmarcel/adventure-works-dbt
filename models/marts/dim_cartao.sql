with
    dim_cartao as (
        select * 
        from {{ ref("int_dimensao_cartao")}}
    )

select *
from dim_cartao