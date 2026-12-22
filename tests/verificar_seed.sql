--------------------------------------------------------------------------------
-- Enterprise ERP (Oracle APEX)
-- tests/verificar_seed.sql: integrity checks over the installed demo data.
--
-- Run after 05_seed.sql. Each check counts the rows that break an invariant;
-- any non-zero count fails the run.
--------------------------------------------------------------------------------
set serveroutput on size unlimited
set define off
whenever sqlerror exit failure rollback
whenever oserror exit failure

declare
  g_falhas pls_integer := 0;

  procedure verificar (p_nome varchar2, p_violacoes number) is
  begin
    if p_violacoes = 0 then
      dbms_output.put_line('  ok     ' || p_nome);
    else
      g_falhas := g_falhas + 1;
      dbms_output.put_line('  FALHA  ' || p_nome || ' -> ' || p_violacoes || ' violação(ões)');
    end if;
  end;

  function contar (p_sql varchar2) return number is
    l_n number;
  begin
    execute immediate p_sql into l_n;
    return l_n;
  end;
begin
  verificar('stock atual = soma dos movimentos', contar(q'[
    select count(*) from erp_produtos p
     where p.stock_atual <> (
       select nvl(sum(case m.tipo when 'ENTRADA' then m.quantidade else -m.quantidade end), 0)
         from erp_mov_estoque m where m.produto_id = p.produto_id)]'));

  verificar('numeração sem falhas em cada ano', contar(q'[
    select count(*) from (
      select ano from erp_faturas where sequencial is not null
       group by ano having max(sequencial) <> count(*))]'));

  verificar('série guarda o último número emitido', contar(q'[
    select count(*) from erp_series_fatura s
     where s.ultimo_numero <> (select max(sequencial) from erp_faturas f where f.ano = s.ano)]'));

  verificar('totais da fatura = soma das linhas', contar(q'[
    select count(*) from erp_faturas f
     where f.total_liquido <> (select nvl(sum(valor_liquido), 0) from erp_fatura_itens i where i.fatura_id = f.fatura_id)
        or f.total_iva     <> (select nvl(sum(valor_iva), 0)     from erp_fatura_itens i where i.fatura_id = f.fatura_id)]'));

  verificar('valor da linha = quantidade x preço', contar(q'[
    select count(*) from erp_fatura_itens
     where valor_liquido <> quantidade * preco_unitario
        or valor_iva <> round(valor_liquido * taxa_iva / 100, 2)]'));

  verificar('numeração segue a ordem cronológica', contar(q'[
    select count(*) from (
      select data_emissao, lag(data_emissao) over (partition by ano order by sequencial) anterior
        from erp_faturas where sequencial is not null)
     where data_emissao < anterior]'));

  verificar('faturas emitidas têm saída de stock', contar(q'[
    select count(*) from erp_faturas f
     where f.status in ('EMITIDA', 'PAGA')
       and not exists (select 1 from erp_mov_estoque m where m.fatura_id = f.fatura_id and m.tipo = 'SAIDA')]'));

  verificar('existem vendas nos últimos 6 meses', case when contar(q'[
    select count(distinct mes) from erp_v_vendas_mensais where mes >= add_months(trunc(sysdate, 'MM'), -5)]') = 6
    then 0 else 1 end);

  verificar('dashboard renderiza com os dados de demo', case when dbms_lob.getlength(pkg_dashboard.render) > 5000 then 0 else 1 end);

  verificar('view de KPIs devolve uma linha', abs(contar('select count(*) from erp_v_kpis') - 1));

  if g_falhas > 0 then
    raise_application_error(-20998, g_falhas || ' verificação(ões) falharam.');
  end if;
end;
/

-- Summary for the log.
select (select count(*) from erp_clientes)                          as clientes,
       (select count(*) from erp_produtos)                          as produtos,
       (select count(*) from erp_faturas where status <> 'RASCUNHO') as faturas,
       (select count(*) from erp_mov_estoque)                       as movimentos,
       (select count(*) from erp_auditoria)                         as auditoria
  from dual;
