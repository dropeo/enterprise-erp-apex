--------------------------------------------------------------------------------
-- Enterprise ERP (Oracle APEX)
-- 06_dashboard.sql: PKG_DASHBOARD renders the home dashboard as HTML.
--
-- The APEX home page has one "Dynamic Content" region whose body is
-- `return pkg_dashboard.render;`. Building the dashboard here instead of in
-- page regions keeps it versioned, reviewable and tested like the rest of the
-- code (see docs/DECISOES.md). Charts are inline SVG and CSS: no JS library.
--
-- Runs after 04_views.sql, because it reads the reporting views.
--------------------------------------------------------------------------------
create or replace package pkg_dashboard authid definer as

  /**
   * Escapes text for HTML. Every value that comes from the database goes
   * through here, so a customer called "<script>" is shown, never run.
   */
  function esc (p_texto in varchar2) return varchar2 deterministic;

  /** Formats an amount as euros, Portuguese style: 1.234,56 €. */
  function eur (p_valor in number) return varchar2 deterministic;

  /** Full dashboard HTML: module tiles, KPI cards, charts and lists. */
  function render return clob;

end pkg_dashboard;
/

create or replace package body pkg_dashboard as

  -- Category palette, also used by the donut legend.
  type t_cores is table of varchar2(7);
  c_cores constant t_cores := t_cores('#2F7CF6', '#F2762E', '#14B8A6', '#6BBF4E', '#A855F7', '#EAB308', '#EF4444');

  function esc (p_texto in varchar2) return varchar2 deterministic is
  begin
    return replace(replace(replace(replace(replace(p_texto,
      '&', '&amp;'), '<', '&lt;'), '>', '&gt;'), '"', '&quot;'), '''', '&#39;');
  end esc;

  function eur (p_valor in number) return varchar2 deterministic is
  begin
    return to_char(nvl(p_valor, 0), 'FM999G999G990D00', 'NLS_NUMERIC_CHARACTERS='',.''') || ' €';
  end eur;

  -- Inside APEX the URL comes from apex_page.get_url: a relative link broke when the
  -- page was reached through a non-friendly URL (it resolved to /ords/<page>, ORDS 404).
  -- Called dynamically so the package still compiles on a plain database for the tests,
  -- where it falls back to the relative link.
  function link (p_pagina in varchar2) return varchar2 is
    l_url varchar2(4000);
  begin
    begin
      execute immediate 'begin :u := apex_page.get_url(p_page => :p); end;' using out l_url, in p_pagina;
    exception
      when others then l_url := null;
    end;
    return esc(nvl(l_url, p_pagina || '?session=' || sys_context('APEX$SESSION', 'APP_SESSION')));
  end link;

  function variacao (p_pct in number, p_bom_quando_sobe in boolean) return varchar2 is
    l_classe varchar2(10);
  begin
    if p_pct is null then
      return '<span class="erp-var">sem comparação</span>';
    end if;
    l_classe := case when (p_pct >= 0) = p_bom_quando_sobe then 'up' else 'down' end;
    return '<span class="erp-var ' || l_classe || '">'
        || case when p_pct >= 0 then '▲ ' else '▼ ' end
        || to_char(abs(p_pct), 'FM999G999G990D0', 'NLS_NUMERIC_CHARACTERS='',.''') || '% vs mesmo período do mês anterior</span>';
  end variacao;

  function estilos return varchar2 is
  begin
    -- No line may start with "@": SQL*Plus would read it as "run script".
    return q'[<style>
.erp-dash{--card:#fff;--line:#E6E9F0;--text:#1F2937;--muted:#6B7280;color:var(--text);display:grid;gap:16px;font-size:14px}
.erp-row{display:grid;gap:16px;grid-template-columns:repeat(4,minmax(0,1fr))}
.erp-row.charts{grid-template-columns:2fr 1fr 1.3fr}
.erp-dash{} @media (max-width:1100px){.erp-row,.erp-row.charts{grid-template-columns:repeat(2,minmax(0,1fr))}}
.erp-dash{} @media (max-width:640px){.erp-row,.erp-row.charts{grid-template-columns:1fr}}
.erp-tile{border-radius:14px;color:#fff;padding:20px;min-height:110px;display:flex;flex-direction:column;justify-content:space-between;text-decoration:none;box-shadow:0 6px 16px rgba(0,0,0,.08);transition:transform .15s}
.erp-tile:hover{transform:translateY(-2px);color:#fff}
.erp-tile .ico{font-size:30px}.erp-tile .nome{font-size:17px;font-weight:600}.erp-tile .info{opacity:.9;font-size:12px}
.erp-card{background:var(--card);border:1px solid var(--line);border-radius:14px;padding:18px;box-shadow:0 2px 8px rgba(0,0,0,.04)}
.erp-card h3{margin:0 0 12px;font-size:15px;font-weight:600}
.erp-kpi .rotulo{color:var(--muted);font-size:13px}.erp-kpi .valor{font-size:26px;font-weight:700;margin:6px 0}
.erp-var{font-size:12px;color:var(--muted)}.erp-var.up{color:#16A34A}.erp-var.down{color:#DC2626}
.erp-alerta{color:#B45309;font-size:12px}
.erp-svg text{font-size:11px;fill:#6B7280}
.erp-donut{width:150px;height:150px;border-radius:50%;margin:4px auto 14px;position:relative}
.erp-donut:after{content:"";position:absolute;inset:32px;background:var(--card);border-radius:50%}
.erp-leg{list-style:none;margin:0;padding:0;font-size:12px}.erp-leg li{display:flex;justify-content:space-between;padding:3px 0}
.erp-leg i{display:inline-block;width:10px;height:10px;border-radius:3px;margin-right:6px}
.erp-bar{margin:8px 0}.erp-bar .t{display:flex;justify-content:space-between;font-size:12px;margin-bottom:3px}
.erp-bar .b{height:8px;background:#EEF2F7;border-radius:6px}.erp-bar .b span{display:block;height:8px;border-radius:6px;background:#2F7CF6}
.erp-list{width:100%;border-collapse:collapse;font-size:13px}.erp-list td{padding:7px 0;border-bottom:1px solid var(--line)}
.erp-list .ok{color:#16A34A;text-align:right}.erp-list .no{color:#9CA3AF;text-align:right}
</style>]';
  end estilos;

  function tile (p_cor varchar2, p_icone varchar2, p_nome varchar2, p_info varchar2, p_pagina varchar2) return varchar2 is
  begin
    return '<a class="erp-tile" style="background:' || p_cor || '" href="' || link(p_pagina) || '">'
        || '<span class="ico fa ' || p_icone || '" aria-hidden="true"></span>'
        || '<span><span class="nome">' || esc(p_nome) || '</span><br><span class="info">' || esc(p_info) || '</span></span></a>';
  end tile;

  function kpi (p_rotulo varchar2, p_valor varchar2, p_rodape varchar2) return varchar2 is
  begin
    return '<div class="erp-card erp-kpi"><div class="rotulo">' || esc(p_rotulo) || '</div>'
        || '<div class="valor">' || esc(p_valor) || '</div>' || p_rodape || '</div>';
  end kpi;

  -- Monthly net sales as an SVG line chart. The current month is still
  -- running, so its segment is dashed instead of looking like a sudden drop.
  function grafico_vendas return varchar2 is
    c_w  constant number := 560;
    c_h  constant number := 200;
    c_px constant number := 40;
    c_py constant number := 20;
    type t_meses is table of erp_v_vendas_mensais%rowtype;
    l_meses  t_meses;
    l_max    number := 0;
    l_x      number;
    l_y      number;
    l_pontos varchar2(4000);
    l_marcas varchar2(8000);
    l_ultimo varchar2(30);
    l_corte  varchar2(30);
    l_em_curso boolean;
  begin
    select * bulk collect into l_meses
      from erp_v_vendas_mensais
     where mes >= add_months(trunc(sysdate, 'MM'), -6)
     order by mes;

    if l_meses.count = 0 then
      return '<p class="erp-var">Sem vendas no período.</p>';
    end if;

    for i in 1 .. l_meses.count loop
      l_max := greatest(l_max, l_meses(i).total_liquido);
    end loop;
    l_max := greatest(l_max, 1);

    for i in 1 .. l_meses.count loop
      l_x := round(c_px + (i - 1) * (c_w - 2 * c_px) / greatest(l_meses.count - 1, 1), 1);
      l_y := round(c_h - c_py - l_meses(i).total_liquido / l_max * (c_h - 2 * c_py), 1);
      l_em_curso := l_meses(i).mes = trunc(sysdate, 'MM');
      l_ultimo := to_char(l_x, 'FM99990D0', 'NLS_NUMERIC_CHARACTERS=''.,''') || ','
               || to_char(l_y, 'FM99990D0', 'NLS_NUMERIC_CHARACTERS=''.,''');
      if not l_em_curso then
        l_pontos := l_pontos || l_ultimo || ' ';
        l_corte  := l_ultimo;
      end if;
      l_marcas := l_marcas
        || '<circle cx="' || to_char(l_x, 'FM99990D0', 'NLS_NUMERIC_CHARACTERS=''.,''')
        || '" cy="' || to_char(l_y, 'FM99990D0', 'NLS_NUMERIC_CHARACTERS=''.,''') || '" r="4" fill="#2F7CF6">'
        || '<title>' || esc(eur(l_meses(i).total_liquido)) || '</title></circle>'
        || '<text x="' || to_char(l_x, 'FM99990D0', 'NLS_NUMERIC_CHARACTERS=''.,''') || '" y="' || (c_h - 2)
        || '" text-anchor="middle">'
        || esc(initcap(to_char(l_meses(i).mes, 'Mon', 'NLS_DATE_LANGUAGE=PORTUGUESE')))
        || case when l_em_curso then ' (em curso)' end || '</text>';
    end loop;

    return '<svg class="erp-svg" viewBox="0 0 ' || c_w || ' ' || c_h || '" width="100%" role="img" '
        || 'aria-label="Vendas líquidas por mês">'
        || '<line x1="' || c_px || '" y1="' || (c_h - c_py) || '" x2="' || (c_w - c_px) || '" y2="' || (c_h - c_py)
        || '" stroke="#E6E9F0"/>'
        || '<polyline points="' || trim(l_pontos) || '" fill="none" stroke="#2F7CF6" stroke-width="3" '
        || 'stroke-linejoin="round" stroke-linecap="round"/>'
        || case when l_em_curso and l_corte is not null then
             '<polyline points="' || l_corte || ' ' || l_ultimo || '" fill="none" stroke="#2F7CF6" '
             || 'stroke-width="3" stroke-dasharray="6 6" stroke-linecap="round"/>' end
        || l_marcas || '</svg>';
  end grafico_vendas;

  -- Net revenue share per category as a CSS conic-gradient donut.
  function grafico_categorias return varchar2 is
    l_total   number;
    l_inicio  number := 0;
    l_fim     number;
    l_partes  varchar2(2000);
    l_legenda varchar2(8000);
    i         pls_integer := 0;
  begin
    select nullif(sum(receita), 0) into l_total from erp_v_vendas_categoria;
    if l_total is null then
      return '<p class="erp-var">Sem vendas.</p>';
    end if;

    for c in (select categoria, receita from erp_v_vendas_categoria order by receita desc) loop
      i := i + 1;
      l_fim := l_inicio + c.receita / l_total * 100;
      l_partes := l_partes || case when i > 1 then ',' end || c_cores(mod(i - 1, c_cores.count) + 1) || ' '
                || to_char(l_inicio, 'FM990D00', 'NLS_NUMERIC_CHARACTERS=''.,''') || '% '
                || to_char(l_fim, 'FM990D00', 'NLS_NUMERIC_CHARACTERS=''.,''') || '%';
      l_legenda := l_legenda || '<li><span><i style="background:' || c_cores(mod(i - 1, c_cores.count) + 1) || '"></i>'
                 || esc(c.categoria) || '</span><span>'
                 || to_char(c.receita / l_total * 100, 'FM990D0', 'NLS_NUMERIC_CHARACTERS='',.''') || '%</span></li>';
      l_inicio := l_fim;
    end loop;

    return '<div class="erp-donut" role="img" aria-label="Receita por categoria" style="background:conic-gradient('
        || l_partes || ')"></div><ul class="erp-leg">' || l_legenda || '</ul>';
  end grafico_categorias;

  function top_produtos return varchar2 is
    l_max  number;
    l_html varchar2(8000);
  begin
    select max(receita) into l_max from erp_v_produtos_mais_vendidos;
    for p in (
      select nome, quantidade_vendida, receita
        from erp_v_produtos_mais_vendidos
       order by receita desc, nome
       fetch first 5 rows only
    ) loop
      l_html := l_html || '<div class="erp-bar"><div class="t"><span>' || esc(p.nome) || '</span><span>'
             || esc(eur(p.receita)) || '</span></div><div class="b"><span style="width:'
             || nvl(round(p.receita / nullif(l_max, 0) * 100), 0) || '%"></span></div></div>';
    end loop;
    return nvl(l_html, '<p class="erp-var">Sem vendas.</p>');
  end top_produtos;

  function resumo_funcionarios return varchar2 is
    l_html varchar2(8000);
  begin
    for f in (
      select nome, cargo, situacao
        from erp_v_resumo_funcionarios
       order by data_admissao desc, nome
       fetch first 6 rows only
    ) loop
      l_html := l_html || '<tr><td>' || esc(f.nome) || '<br><span class="erp-var">' || esc(f.cargo) || '</span></td>'
             || '<td class="' || case f.situacao when 'Ativo' then 'ok' else 'no' end || '">'
             || esc(f.situacao) || '</td></tr>';
    end loop;
    if l_html is null then
      return '<p class="erp-var">Sem funcionários.</p>';
    end if;
    return '<table class="erp-list">' || l_html || '</table>';
  end resumo_funcionarios;

  function alertas_estoque return varchar2 is
    l_html varchar2(8000);
  begin
    for a in (select nome, stock_atual, stock_minimo from erp_v_alerta_estoque
               order by em_falta desc, nome fetch first 5 rows only) loop
      l_html := l_html || '<tr><td>' || esc(a.nome) || '</td><td class="no">' || a.stock_atual
             || ' / mín. ' || a.stock_minimo || '</td></tr>';
    end loop;
    return nvl2(l_html, '<table class="erp-list">' || l_html || '</table>',
                '<p class="erp-var">Nenhum produto abaixo do mínimo.</p>');
  end alertas_estoque;

  function ultimas_faturas return varchar2 is
    l_html varchar2(8000);
  begin
    for f in (select f.numero, c.nome cliente, f.total, f.status
                from erp_faturas f join erp_clientes c on c.cliente_id = f.cliente_id
               where f.status <> 'RASCUNHO'
               order by f.data_emissao desc, f.fatura_id desc fetch first 5 rows only) loop
      l_html := l_html || '<tr><td>' || esc(f.numero) || '<br><span class="erp-var">' || esc(f.cliente)
             || '</span></td><td class="' || case f.status when 'CANCELADA' then 'no' else 'ok' end || '">'
             || esc(eur(f.total)) || '<br><span class="erp-var">' || esc(initcap(f.status)) || '</span></td></tr>';
    end loop;
    if l_html is null then
      return '<p class="erp-var">Sem faturas emitidas.</p>';
    end if;
    return '<table class="erp-list">' || l_html || '</table>';
  end ultimas_faturas;

  function render return clob is
    k      erp_v_kpis%rowtype;
    l_html clob;
  begin
    select * into k from erp_v_kpis;

    l_html := estilos || '<div class="erp-dash">';

    l_html := l_html || '<div class="erp-row">'
      || tile('#2F7CF6', 'fa-file-text-o', 'Faturação', k.faturas_por_receber || ' faturas por receber', 'faturas')
      || tile('#F2762E', 'fa-cubes', 'Estoque', k.produtos_abaixo_minimo || ' abaixo do mínimo', 'produtos')
      || tile('#14B8A6', 'fa-users', 'Clientes', k.clientes_ativos || ' clientes ativos', 'clientes')
      || tile('#6BBF4E', 'fa-id-card-o', 'Recursos Humanos', k.funcionarios_ativos || ' funcionários ativos', 'funcionarios')
      || '</div>';

    l_html := l_html || '<div class="erp-row">'
      || kpi('Receita do mês', eur(k.receita_mes), variacao(k.receita_variacao_pct, true))
      || kpi('Despesas do mês', eur(k.despesas_mes), variacao(k.despesas_variacao_pct, false))
      || kpi('Resultado do mês', eur(k.resultado_mes), '<span class="erp-var">receita líquida − despesas</span>')
      || kpi('Valor em estoque', eur(k.valor_estoque),
             case when k.produtos_abaixo_minimo > 0
                  then '<span class="erp-alerta">⚠ ' || k.produtos_abaixo_minimo || ' produto(s) abaixo do mínimo</span>'
                  else '<span class="erp-var">ao custo de compra</span>' end)
      || '</div>';

    l_html := l_html || '<div class="erp-row charts">'
      || '<div class="erp-card"><h3>Vendas mensais (líquido)</h3>' || grafico_vendas || '</div>'
      || '<div class="erp-card"><h3>Receita por categoria</h3>' || grafico_categorias || '</div>'
      || '<div class="erp-card"><h3>Resumo de funcionários</h3>' || resumo_funcionarios || '</div>'
      || '</div>';

    l_html := l_html || '<div class="erp-row charts">'
      || '<div class="erp-card"><h3>Top produtos</h3>' || top_produtos || '</div>'
      || '<div class="erp-card"><h3>Alertas de estoque</h3>' || alertas_estoque || '</div>'
      || '<div class="erp-card"><h3>Últimas faturas</h3>' || ultimas_faturas || '</div>'
      || '</div></div>';

    return l_html;
  end render;

end pkg_dashboard;
/
