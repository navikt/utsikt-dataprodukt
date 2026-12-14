select
    resk_oppdrag_kode,
    faggruppe_navn,
    beregnet_dato,
    belop_brutto
from {{ source('venteregister_agg', 'agg_belop_per_oppdrag_kode_dag') }}