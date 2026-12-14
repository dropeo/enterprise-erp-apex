--------------------------------------------------------------------------------
-- Enterprise ERP (Oracle APEX)
-- 04_views.sql: reporting views used by the dashboard and report pages.
--
-- Revenue counts only EMITIDA and PAGA invoices: drafts are not sales and
-- cancelled invoices were reversed.
--------------------------------------------------------------------------------

-- Valid sales lines, the base of every sales report.
create or replace view erp_v_vendas_itens as
select f.fatura_id,
       f.numero,
       f.data_emissao,
       trunc(f.data_emissao, 'MM') as mes,
       f.cliente_id,
       f.vendedor_id,
       i.produto_id,
       i.quantidade,
       i.valor_liquido,
       i.valor_iva,
       i.valor_liquido + i.valor_iva as valor_total
  from erp_faturas f
  join erp_fatura_itens i on i.fatura_id = f.fatura_id
 where f.status in ('EMITIDA', 'PAGA');

comment on table erp_v_vendas_itens is 'Lines of issued or paid invoices. Base for sales reports.';

-- Sales per month (dashboard "Sales Overview" chart and sales-by-period report).
create or replace view erp_v_vendas_mensais as
select trunc(data_emissao, 'MM') as mes,
       count(*)                  as num_faturas,
       sum(total_liquido)        as total_liquido,
       sum(total_iva)            as total_iva,
       sum(total)                as total
  from erp_faturas
 where status in ('EMITIDA', 'PAGA')
 group by trunc(data_emissao, 'MM');

comment on table erp_v_vendas_mensais is 'Monthly sales totals.';

-- Expenses per month.
create or replace view erp_v_despesas_mensais as
select trunc(data_despesa, 'MM') as mes,
       sum(valor)                as total
  from erp_despesas
 group by trunc(data_despesa, 'MM');

comment on table erp_v_despesas_mensais is 'Monthly expense totals.';

-- Revenue (net of VAT, since VAT is not company income) vs. expenses per month.
create or replace view erp_v_receitas_despesas as
with meses as (
  select mes from erp_v_vendas_mensais
  union
  select mes from erp_v_despesas_mensais
)
select m.mes,
       nvl(v.total_liquido, 0)                       as receita,
       nvl(d.total, 0)                               as despesa,
       nvl(v.total_liquido, 0) - nvl(d.total, 0)     as resultado
  from meses m
  left join erp_v_vendas_mensais   v on v.mes = m.mes
  left join erp_v_despesas_mensais d on d.mes = m.mes;

comment on table erp_v_receitas_despesas is 'Net revenue, expenses and result per month.';

-- Best-selling products (dashboard "Top Products" and report).
create or replace view erp_v_produtos_mais_vendidos as
select p.produto_id,
       p.sku,
       p.nome,
       c.nome                                                as categoria,
       sum(v.quantidade)                                     as quantidade_vendida,
       sum(v.valor_liquido)                                  as receita,
       rank() over (order by sum(v.quantidade) desc)         as posicao
  from erp_v_vendas_itens v
  join erp_produtos   p on p.produto_id = v.produto_id
  join erp_categorias c on c.categoria_id = p.categoria_id
 group by p.produto_id, p.sku, p.nome, c.nome;

comment on table erp_v_produtos_mais_vendidos is 'Products ranked by quantity sold.';

-- Sales per category (donut chart).
create or replace view erp_v_vendas_categoria as
select c.nome               as categoria,
       sum(v.quantidade)    as quantidade,
       sum(v.valor_liquido) as receita
  from erp_v_vendas_itens v
  join erp_produtos   p on p.produto_id = v.produto_id
  join erp_categorias c on c.categoria_id = p.categoria_id
 group by c.nome;

comment on table erp_v_vendas_categoria is 'Net revenue per product category.';

-- Customers who buy the most.
create or replace view erp_v_top_clientes as
select c.cliente_id,
       c.nome,
       c.cidade,
       count(f.fatura_id)                         as num_faturas,
       sum(f.total)                               as total_comprado,
       max(f.data_emissao)                        as ultima_compra,
       rank() over (order by sum(f.total) desc)   as posicao
  from erp_clientes c
  join erp_faturas  f on f.cliente_id = c.cliente_id
 where f.status in ('EMITIDA', 'PAGA')
 group by c.cliente_id, c.nome, c.cidade;

comment on table erp_v_top_clientes is 'Customers ranked by total purchased (VAT included).';

-- Purchase history per customer (customer detail page).
create or replace view erp_v_historico_cliente as
select f.cliente_id,
       f.fatura_id,
       f.numero,
       f.data_emissao,
       f.status,
       f.total,
       (select count(*) from erp_fatura_itens i where i.fatura_id = f.fatura_id) as num_itens
  from erp_faturas f
 where f.status <> 'RASCUNHO';

comment on table erp_v_historico_cliente is 'Every non-draft invoice of each customer.';

-- Stock value at cost, with the low-stock flag.
create or replace view erp_v_valor_estoque as
select p.produto_id,
       p.sku,
       p.nome,
       c.nome                                             as categoria,
       p.stock_atual,
       p.stock_minimo,
       p.custo,
       p.stock_atual * p.custo                            as valor_custo,
       p.stock_atual * p.preco                            as valor_venda,
       case when p.stock_atual <= p.stock_minimo then 'S' else 'N' end as abaixo_minimo
  from erp_produtos   p
  join erp_categorias c on c.categoria_id = p.categoria_id
 where p.ativo = 'S';

comment on table erp_v_valor_estoque is 'Active products with stock valued at cost and at sale price.';

-- Low-stock alert list.
create or replace view erp_v_alerta_estoque as
select produto_id, sku, nome, categoria, stock_atual, stock_minimo,
       stock_minimo - stock_atual as em_falta
  from erp_v_valor_estoque
 where abaixo_minimo = 'S';

comment on table erp_v_alerta_estoque is 'Products at or below minimum stock.';

-- Employee summary (dashboard "Employee Summary").
create or replace view erp_v_resumo_funcionarios as
select f.funcionario_id,
       f.nome,
       c.nome   as cargo,
       d.nome   as departamento,
       f.data_admissao,
       case f.ativo when 'S' then 'Ativo' else 'Inativo' end as situacao
  from erp_funcionarios  f
  join erp_cargos        c on c.cargo_id = f.cargo_id
  join erp_departamentos d on d.departamento_id = f.departamento_id;

comment on table erp_v_resumo_funcionarios is 'Employees with position and department.';

-- One-row KPI view for the dashboard cards. The current month so far is
-- compared with the same days of the previous month: comparing half a month
-- with a full one would always show a false drop.
create or replace view erp_v_kpis as
with ref as (
  select trunc(sysdate, 'MM')                  as mes_atual,
         add_months(trunc(sysdate, 'MM'), -1)  as mes_anterior
    from dual
),
receita as (
  select sum(case when f.data_emissao >= r.mes_atual then f.total_liquido end) as atual,
         sum(case when f.data_emissao >= r.mes_anterior
                   and f.data_emissao <  add_months(sysdate, -1) then f.total_liquido end) as anterior
    from erp_faturas f cross join ref r
   where f.status in ('EMITIDA', 'PAGA')
),
despesa as (
  select sum(case when d.data_despesa >= r.mes_atual then d.valor end) as atual,
         sum(case when d.data_despesa >= r.mes_anterior
                   and d.data_despesa <  add_months(sysdate, -1) then d.valor end) as anterior
    from erp_despesas d cross join ref r
)
select nvl(rc.atual, 0)                                                         as receita_mes,
       nvl(rc.anterior, 0)                                                      as receita_mes_anterior,
       round(100 * (nvl(rc.atual, 0) - rc.anterior) / nullif(rc.anterior, 0), 1) as receita_variacao_pct,
       nvl(dp.atual, 0)                                                         as despesas_mes,
       nvl(dp.anterior, 0)                                                      as despesas_mes_anterior,
       round(100 * (nvl(dp.atual, 0) - dp.anterior) / nullif(dp.anterior, 0), 1) as despesas_variacao_pct,
       nvl(rc.atual, 0) - nvl(dp.atual, 0)                                      as resultado_mes,
       (select nvl(sum(total), 0) from erp_faturas where status = 'EMITIDA')    as valor_por_receber,
       (select count(*) from erp_faturas where status = 'EMITIDA')              as faturas_por_receber,
       (select count(*) from erp_clientes where ativo = 'S')                    as clientes_ativos,
       (select count(*) from erp_produtos where ativo = 'S')                    as produtos_ativos,
       (select count(*) from erp_v_alerta_estoque)                              as produtos_abaixo_minimo,
       (select nvl(sum(valor_custo), 0) from erp_v_valor_estoque)               as valor_estoque,
       (select count(*) from erp_funcionarios where ativo = 'S')                as funcionarios_ativos
  from receita rc cross join despesa dp;

comment on table erp_v_kpis is 'Single row with the dashboard KPIs, month to date vs. the same days of the previous month.';
