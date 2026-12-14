with 

agg_belop_per_oppdrag_kode_dag as (
    select
        resk_oppdrag_kode,
        beregnet_dato,
        sum(belop_brutto) as belop_brutto
    from {{ ref('stg_venteregister__agg_belop_per_oppdrag_kode_dag') }}
    group by resk_oppdrag_kode, beregnet_dato
),

ref_fak_saldo_postert as (
    select
        postert_ur_dato,
        oppdrag_kode,
        oppdrag_navn,
        sum(sum_kredit) as sum_kredit
    from {{ ref('fak_saldo_postert') }}
    where postert_ur_dato > date_add(current_date(), interval -60 day)
    and hovedkonto_nr = '084'
    group by postert_ur_dato, oppdrag_kode, oppdrag_navn
),

join_os_ur as (
    select
        agg_belop_per_oppdrag_kode_dag.beregnet_dato as beregnet_dato,
        agg_belop_per_oppdrag_kode_dag.resk_oppdrag_kode as resk_oppdrag_kode,
        ref_fak_saldo_postert.postert_ur_dato as postert_ur_dato,
        ref_fak_saldo_postert.oppdrag_kode as oppdrag_kode,
        agg_belop_per_oppdrag_kode_dag.belop_brutto as beregnet_belop,
        ref_fak_saldo_postert.sum_kredit as utbetalt_belop,
        ref_fak_saldo_postert.oppdrag_navn
    from agg_belop_per_oppdrag_kode_dag
    full outer join ref_fak_saldo_postert on agg_belop_per_oppdrag_kode_dag.resk_oppdrag_kode = ref_fak_saldo_postert.oppdrag_kode
        and agg_belop_per_oppdrag_kode_dag.beregnet_dato = ref_fak_saldo_postert.postert_ur_dato
), 

agg_all as (
    select 
        coalesce(beregnet_dato, postert_ur_dato) as dato,
        coalesce(resk_oppdrag_kode, oppdrag_kode) as oppdrag_kode,
        oppdrag_navn,
        beregnet_belop,
        utbetalt_belop
    from join_os_ur
),

final as (
    select
        dato,
        oppdrag_kode,
        oppdrag_navn,
        beregnet_belop,
        utbetalt_belop
    from agg_all
)
select * from final