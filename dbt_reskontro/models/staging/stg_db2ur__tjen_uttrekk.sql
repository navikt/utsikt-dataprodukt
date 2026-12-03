select
    trim(kode_uttrekk) as kode_uttrekk,
    trim(beskrivelse) as kode_uttrekk_beskrivelse
from {{ source('UR', 'v_tjen_uttrekk') }}
