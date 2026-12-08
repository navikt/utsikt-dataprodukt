with 

agg_belop_per_oppdrag_kode_dag as (
    select
        resk_oppdrag_kode,
        faggruppe_navn,
        beregnet_dato,
        belop_brutto
    from {{ ref('stg_venteregister__agg_belop_per_oppdrag_kode_dag') }}
),

ref_fak_saldo_postert as (
    select
        postert_ur_dato,
        oppdrag_kode,
        oppdrag_navn,
        sum_kredit
    from {{ ref('fak_saldo_postert') }}
    where postert_ur_dato > date_add(current_date(), interval -60 day)
),

join_os_ur as (
    select
        agg_belop_per_oppdrag_kode_dag.beregnet_dato as dato,
        agg_belop_per_oppdrag_kode_dag.resk_oppdrag_kode as oppdrag_kode,
        agg_belop_per_oppdrag_kode_dag.belop_brutto as beregnet_belop,
        ref_fak_saldo_postert.sum_kredit as utbetalt_belop,
        ref_fak_saldo_postert.postert_ur_dato as postert_ur_dato,
        ref_fak_saldo_postert.oppdrag_navn
    from agg_belop_per_oppdrag_kode_dag
    full join ref_fak_saldo_postert on agg_belop_per_oppdrag_kode_dag.resk_oppdrag_kode = ref_fak_saldo_postert.oppdrag_kode
        and agg_belop_per_oppdrag_kode_dag.beregnet_dato = ref_fak_saldo_postert.postert_ur_dato
), 

final as (
    select
        dato,
        oppdrag_kode,
        oppdrag_navn,
        beregnet_belop,
        utbetalt_belop
    from join_os_ur
)
select * from final