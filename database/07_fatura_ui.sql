--------------------------------------------------------------------------------
-- Enterprise ERP (Oracle APEX)
-- 07_fatura_ui.sql: PKG_FATURA_UI backs the invoice page of the APEX app.
--
-- The page has one process that calls `processar` with the button pressed
-- (:REQUEST). Every rule stays in PKG_FATURACAO; this package only routes the
-- action and renders the invoice, so the page logic is tested like the rest.
--
-- Runs after 06_dashboard.sql, because it reuses its HTML helpers.
--------------------------------------------------------------------------------
create or replace package pkg_fatura_ui authid definer as

  /** Status of the invoice, or null for a new one. */
  function status_de (p_fatura_id in number) return varchar2;

  /** Employee linked to the signed-in user, used as the default salesperson. */
  function vendedor_do_usuario return number;

  /**
   * Runs the action of the button pressed on the invoice page.
   * CRIAR returns the new invoice in p_fatura_id; EXCLUIR clears it.
   * Business errors come from PKG_FATURACAO unchanged (ORA-20xxx).
   */
  procedure processar (
    p_acao        in            varchar2,
    p_fatura_id   in out nocopy number,
    p_cliente_id  in            number   default null,
    p_vendedor_id in            number   default null,
    p_produto_id  in            number   default null,
    p_quantidade  in            number   default null,
    p_motivo      in            varchar2 default null
  );

  /** Invoice header, lines and totals as HTML. Empty for a new invoice. */
  function render (p_fatura_id in number) return clob;

  /**
   * Message of a business error without the "ORA-20xxx: " prefix, for the
   * user. Null for any other error, which the page re-raises unchanged.
   */
  function mensagem_de_erro (p_sqlcode in number, p_sqlerrm in varchar2) return varchar2;

end pkg_fatura_ui;
/

create or replace package body pkg_fatura_ui as

  c_err_argumento constant pls_integer := -20001;

  function status_de (p_fatura_id in number) return varchar2 is
    l_status erp_faturas.status%type;
  begin
    select status into l_status from erp_faturas where fatura_id = p_fatura_id;
    return l_status;
  exception
    when no_data_found then
      return null;
  end status_de;

  function vendedor_do_usuario return number is
    l_id erp_funcionarios.funcionario_id%type;
  begin
    select funcionario_id into l_id
      from erp_funcionarios
     where username = upper(pkg_auditoria.usuario_atual)
       and ativo = 'S'
     order by funcionario_id  -- a login may be linked to more than one employee
     fetch first 1 row only;
    return l_id;
  exception
    when no_data_found then
      return null;
  end vendedor_do_usuario;

  procedure processar (
    p_acao        in            varchar2,
    p_fatura_id   in out nocopy number,
    p_cliente_id  in            number   default null,
    p_vendedor_id in            number   default null,
    p_produto_id  in            number   default null,
    p_quantidade  in            number   default null,
    p_motivo      in            varchar2 default null
  ) is
  begin
    case p_acao
      when 'CRIAR'     then p_fatura_id := pkg_faturacao.criar_rascunho(p_cliente_id, p_vendedor_id);
      when 'ADICIONAR' then pkg_faturacao.adicionar_item(p_fatura_id, p_produto_id, p_quantidade);
      when 'REMOVER'   then pkg_faturacao.remover_item(p_fatura_id, p_produto_id);
      when 'EMITIR'    then pkg_faturacao.emitir(p_fatura_id);
      when 'PAGAR'     then pkg_faturacao.marcar_paga(p_fatura_id);
      when 'CANCELAR'  then pkg_faturacao.cancelar(p_fatura_id, p_motivo);
      when 'EXCLUIR'   then
        pkg_faturacao.excluir_rascunho(p_fatura_id);
        p_fatura_id := null;
      else
        raise_application_error(c_err_argumento, 'Ação desconhecida.');
    end case;
  end processar;

  function render (p_fatura_id in number) return clob is
    l_html  clob;
    l_linha varchar2(4000);
    l_cor   varchar2(7);
  begin
    for f in (
      select f.numero, f.status, f.data_emissao, f.data_pagamento,
             f.total_liquido, f.total_iva, f.total, f.observacoes,
             c.nome cliente, c.nif, v.nome vendedor
        from erp_faturas f
        join erp_clientes c     on c.cliente_id = f.cliente_id
        join erp_funcionarios v on v.funcionario_id = f.vendedor_id
       where f.fatura_id = p_fatura_id
    ) loop
      l_cor := case f.status when 'RASCUNHO' then '#6B7280' when 'EMITIDA' then '#2F7CF6'
                             when 'PAGA' then '#16A34A' else '#DC2626' end;
      l_html := q'[<style>
.erp-fat{font-size:14px}.erp-fat h2{margin:0;font-size:22px}
.erp-fat .cab{display:flex;justify-content:space-between;gap:16px;flex-wrap:wrap;margin-bottom:16px}
.erp-fat .st{display:inline-block;padding:3px 10px;border-radius:999px;color:#fff;font-size:12px;font-weight:600}
.erp-fat table{width:100%;border-collapse:collapse}.erp-fat th,.erp-fat td{padding:8px;border-bottom:1px solid #E6E9F0;text-align:right}
.erp-fat th:first-child,.erp-fat td:first-child{text-align:left}.erp-fat .tot td{border:0;font-weight:600}
.erp-fat .muted{color:#6B7280;font-size:12px}
</style>]'
        || '<div class="erp-fat"><div class="cab"><div><h2>' || pkg_dashboard.esc(nvl(f.numero, 'Rascunho')) || '</h2>'
        || '<span class="st" style="background:' || l_cor || '">' || pkg_dashboard.esc(initcap(f.status)) || '</span></div>'
        || '<div><b>' || pkg_dashboard.esc(f.cliente) || '</b><br><span class="muted">NIF ' || pkg_dashboard.esc(f.nif)
        || '</span></div><div><span class="muted">Vendedor</span><br>' || pkg_dashboard.esc(f.vendedor) || '</div>'
        || '<div><span class="muted">Emissão</span><br>' || nvl(to_char(f.data_emissao, 'DD/MM/YYYY HH24:MI'), '—')
        || case when f.data_pagamento is not null
                then '<br><span class="muted">Paga em ' || to_char(f.data_pagamento, 'DD/MM/YYYY') || '</span>' end
        || '</div></div><table><tr><th>Produto</th><th>Qtd.</th><th>Preço</th><th>IVA</th><th>Líquido</th><th>Total</th></tr>';

      for i in (
        select p.nome, i.quantidade, i.preco_unitario, i.taxa_iva, i.valor_liquido, i.valor_iva
          from erp_fatura_itens i
          join erp_produtos p on p.produto_id = i.produto_id
         where i.fatura_id = p_fatura_id
         order by p.nome
      ) loop
        l_linha := '<tr><td>' || pkg_dashboard.esc(i.nome) || '</td><td>' || i.quantidade || '</td><td>'
                || pkg_dashboard.esc(pkg_dashboard.eur(i.preco_unitario)) || '</td><td>' || i.taxa_iva || '%</td><td>'
                || pkg_dashboard.esc(pkg_dashboard.eur(i.valor_liquido)) || '</td><td>'
                || pkg_dashboard.esc(pkg_dashboard.eur(i.valor_liquido + i.valor_iva)) || '</td></tr>';
        l_html := l_html || l_linha;
      end loop;

      l_html := l_html
        || '<tr class="tot"><td colspan="5">Total líquido</td><td>' || pkg_dashboard.esc(pkg_dashboard.eur(f.total_liquido)) || '</td></tr>'
        || '<tr class="tot"><td colspan="5">IVA</td><td>' || pkg_dashboard.esc(pkg_dashboard.eur(f.total_iva)) || '</td></tr>'
        || '<tr class="tot"><td colspan="5">Total</td><td>' || pkg_dashboard.esc(pkg_dashboard.eur(f.total)) || '</td></tr>'
        || '</table>'
        || case when f.observacoes is not null
                then '<p class="muted">Observações: ' || pkg_dashboard.esc(f.observacoes) || '</p>' end
        || '</div>';
    end loop;
    return l_html;
  end render;

  function mensagem_de_erro (p_sqlcode in number, p_sqlerrm in varchar2) return varchar2 is
  begin
    if p_sqlcode not between -20999 and -20000 then
      return null;
    end if;
    return regexp_substr(regexp_replace(p_sqlerrm, '^ORA-2[0-9]{4}: '), '[^' || chr(10) || ']+');
  end mensagem_de_erro;

end pkg_fatura_ui;
/
