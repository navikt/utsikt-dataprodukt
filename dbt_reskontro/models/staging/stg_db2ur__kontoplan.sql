select
    hovedkontonr as hovedkonto_nr,
    underkontonr as underkonto_nr,
    oebs_artskonto,
    kontonavn_oebs as oebs_kontonavn,
    bevilgningskonto,
    hovedkonto_navn,
    underkonto_navn_nb as underkonto_navn,
    trim(kode_uttrekk) as uttrekk_kode,
    ray_fom,
    lopenr
from {{ source('UR', 'v_kontoplan') }}
