with 
    bridge_motivo_venda as (
        select * 
        from {{ ref("int_ponte_motivo_venda")}}
    )

select *
from bridge_motivo_venda