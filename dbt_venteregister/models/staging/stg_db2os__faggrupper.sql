select
    trim(kode_faggruppe) as faggruppe_kode,
    trim(navn_faggruppe) as faggruppe_navn, 
    trim(kode_resk_oppdrag) as resk_oppdrag_kode
from {{ source('OS', 't_faggruppe') }}
