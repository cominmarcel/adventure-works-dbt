with
    dim_localidades as (
        select * 
        from {{ ref("int_dimensao_localidades")}}
    )

select *
from dim_localidades