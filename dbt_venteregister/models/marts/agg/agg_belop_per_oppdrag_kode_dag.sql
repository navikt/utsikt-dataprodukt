--agg_belop_per_oppdrag_kode_dag
with

ref_fak_stoppnivaer as (
    select
        resk_oppdrag_kode,
        faggruppe_navn,
        belop_brutto,
        beregnet_dato,
    from {{ ref('fak_stoppnivaer') }}
    --kun siste 60 dager i første omgang
    where cast(date_trunc(lastet_tid_kilde, day) as date) > date_add(current_date(), interval -60 day) 
    
),

beregne_belop as (
    select
        resk_oppdrag_kode,
        faggruppe_navn,
        beregnet_dato,
        sum(belop_brutto) as belop_brutto
    from ref_fak_stoppnivaer
    group by resk_oppdrag_kode, faggruppe_navn, beregnet_dato
),

final as (
    select
        resk_oppdrag_kode,
        faggruppe_navn,
        beregnet_dato,
        belop_brutto
    from beregne_belop
)

select * from final
