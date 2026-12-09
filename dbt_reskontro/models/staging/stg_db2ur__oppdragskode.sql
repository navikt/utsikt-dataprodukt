select
    kode_oppdrag_num as oppdrag_nr,
    trim(kode_oppdrag) as oppdrag_kode,
    trim(oppdragsnavn) as oppdrag_navn
from {{ source('UR', 'v_oppdragskode') }}
