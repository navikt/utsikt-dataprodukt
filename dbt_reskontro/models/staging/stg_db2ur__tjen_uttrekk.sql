select
    trim(kode_uttrekk) as uttrekk_kode,
    trim(beskrivelse) as uttrekk_kode_beskrivelse
from {{ source('UR', 'v_tjen_uttrekk') }}
