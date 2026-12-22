--------------------------------------------------------------------------------
-- Enterprise ERP (Oracle APEX)
-- tests/test_regras_negocio.sql: unit tests for PKG_ESTOQUE and PKG_FATURACAO.
--
-- Plain PL/SQL with assertions, so it runs anywhere the app runs, including
-- apex.oracle.com where utPLSQL cannot be installed (see docs/DECISOES.md).
-- Each test runs inside a savepoint and is rolled back: tests create their own
-- fixtures and leave the schema exactly as they found it.
-- Ends with ORA-20998 when any test fails, so CI turns red.
--------------------------------------------------------------------------------
set serveroutput on size unlimited
set define off
whenever sqlerror exit failure rollback
whenever oserror exit failure

declare
  g_total  pls_integer := 0;
  g_falhas pls_integer := 0;

  -- Fixture ids, recreated for every test.
  g_cliente   number;
  g_vendedor  number;
  g_categoria number;
  g_prod_a    number;  -- 10.00 EUR, 23% VAT, stock 10, minimum 3
  g_prod_b    number;  -- 32.00 EUR,  6% VAT, stock 2,  minimum 1

  e_falha exception;
  pragma exception_init(e_falha, -20999);

  ------------------------------------------------------------------------------
  -- Assertions
  ------------------------------------------------------------------------------
  procedure falhar (p_msg varchar2) is
  begin
    raise_application_error(-20999, p_msg);
  end;

  procedure assert_eq (p_esperado number, p_obtido number, p_msg varchar2) is
  begin
    if p_obtido is null or p_esperado <> p_obtido then
      falhar(p_msg || ': esperado ' || p_esperado || ', obtido ' || nvl(to_char(p_obtido), 'null'));
    end if;
  end;

  procedure assert_eq (p_esperado varchar2, p_obtido varchar2, p_msg varchar2) is
  begin
    if p_obtido is null or p_esperado <> p_obtido then
      falhar(p_msg || ': esperado "' || p_esperado || '", obtido "' || nvl(p_obtido, 'null') || '"');
    end if;
  end;

  procedure assert_true (p_condicao boolean, p_msg varchar2) is
  begin
    if not nvl(p_condicao, false) then
      falhar(p_msg);
    end if;
  end;

  -- Call inside "when others" right after the code that should have failed.
  procedure assert_erro (p_esperado pls_integer, p_msg varchar2) is
  begin
    if sqlcode = -20999 then
      raise_application_error(-20999, sqlerrm);  -- an assertion failed, keep its message
    end if;
    assert_eq(p_esperado, sqlcode, p_msg);
  end;

  ------------------------------------------------------------------------------
  -- Fixtures and helpers
  ------------------------------------------------------------------------------
  procedure criar_fixtures is
    l_cargo number;
    l_depto number;
  begin
    insert into erp_categorias (nome) values ('TESTE Categoria') returning categoria_id into g_categoria;
    insert into erp_cargos (nome, salario_base) values ('TESTE Cargo', 1000) returning cargo_id into l_cargo;
    insert into erp_departamentos (nome) values ('TESTE Depto') returning departamento_id into l_depto;

    insert into erp_clientes (nome, nif, email)
    values ('TESTE Cliente', '999999990', 'teste@cliente.example')
    returning cliente_id into g_cliente;

    insert into erp_funcionarios (nome, email, cargo_id, departamento_id, salario, data_admissao)
    values ('TESTE Vendedor', 'teste@vendedor.example', l_cargo, l_depto, 1000, date '2020-01-01')
    returning funcionario_id into g_vendedor;

    insert into erp_produtos (sku, nome, categoria_id, preco, custo, taxa_iva, stock_minimo)
    values ('TST-A', 'TESTE Produto A', g_categoria, 10, 6, 23, 3)
    returning produto_id into g_prod_a;

    insert into erp_produtos (sku, nome, categoria_id, preco, custo, taxa_iva, stock_minimo)
    values ('TST-B', 'TESTE Produto B', g_categoria, 32, 20, 6, 1)
    returning produto_id into g_prod_b;

    pkg_estoque.registrar_entrada(g_prod_a, 10, 'Stock de teste');
    pkg_estoque.registrar_entrada(g_prod_b, 2, 'Stock de teste');
  end;

  function stock (p_produto_id number) return number is
    l_stock number;
  begin
    select stock_atual into l_stock from erp_produtos where produto_id = p_produto_id;
    return l_stock;
  end;

  function fatura (p_fatura_id number) return erp_faturas%rowtype is
    l_fatura erp_faturas%rowtype;
  begin
    select * into l_fatura from erp_faturas where fatura_id = p_fatura_id;
    return l_fatura;
  end;

  -- Draft with 2 x A (20.00 + 4.60 VAT) and 1 x B (32.00 + 1.92 VAT).
  function rascunho_padrao return number is
    l_id number := pkg_faturacao.criar_rascunho(g_cliente, g_vendedor);
  begin
    pkg_faturacao.adicionar_item(l_id, g_prod_a, 2);
    pkg_faturacao.adicionar_item(l_id, g_prod_b, 1);
    return l_id;
  end;

  ------------------------------------------------------------------------------
  -- PKG_ESTOQUE
  ------------------------------------------------------------------------------
  procedure t_entrada_aumenta_stock is
    l_movs number;
  begin
    pkg_estoque.registrar_entrada(g_prod_a, 5, 'Compra');
    assert_eq(15, stock(g_prod_a), 'stock depois da entrada');
    select count(*) into l_movs from erp_mov_estoque where produto_id = g_prod_a and tipo = 'ENTRADA';
    assert_eq(2, l_movs, 'movimentos de entrada registados');
  end;

  procedure t_saida_diminui_stock is
  begin
    pkg_estoque.registrar_saida(g_prod_a, 4, 'Quebra');
    assert_eq(6, stock(g_prod_a), 'stock depois da saída');
  end;

  procedure t_saida_sem_stock_falha is
  begin
    begin
      pkg_estoque.registrar_saida(g_prod_a, 11, 'Venda');
      falhar('deveria recusar saída maior que o stock');
    exception
      when others then assert_erro(-20010, 'código do erro');
    end;
    assert_eq(10, stock(g_prod_a), 'stock inalterado');
  end;

  procedure t_quantidade_invalida_falha is
    type t_qtds is table of number;
    l_qtds t_qtds := t_qtds(0, -1, 1.5, null);
  begin
    for i in 1 .. l_qtds.count loop
      begin
        pkg_estoque.registrar_entrada(g_prod_a, l_qtds(i), 'Compra');
        falhar('deveria recusar quantidade ' || nvl(to_char(l_qtds(i)), 'null'));
      exception
        when others then assert_erro(-20001, 'quantidade ' || nvl(to_char(l_qtds(i)), 'null'));
      end;
    end loop;
  end;

  procedure t_alerta_stock_minimo is
  begin
    assert_true(not pkg_estoque.abaixo_do_minimo(g_prod_a), 'stock 10 > mínimo 3');
    pkg_estoque.registrar_saida(g_prod_a, 7, 'Venda');
    assert_true(pkg_estoque.abaixo_do_minimo(g_prod_a), 'stock 3 = mínimo 3 deve alertar');
  end;

  procedure t_movimentos_imutaveis is
  begin
    begin
      update erp_mov_estoque set quantidade = 999 where produto_id = g_prod_a;
      falhar('deveria impedir alteração de movimento');
    exception
      when others then assert_erro(-20031, 'código do erro');
    end;
  end;

  ------------------------------------------------------------------------------
  -- PKG_FATURACAO
  ------------------------------------------------------------------------------
  procedure t_calculo_iva_arredonda is
  begin
    assert_eq(2.31, pkg_faturacao.calcular_iva(10.05, 23), '10.05 a 23%');
    assert_eq(0.03, pkg_faturacao.calcular_iva(0.50, 6), '0.50 a 6% arredonda para cima');
    assert_eq(0, pkg_faturacao.calcular_iva(100, 0), 'isento');
  end;

  procedure t_rascunho_cliente_inativo_falha is
    l_id number;
  begin
    update erp_clientes set ativo = 'N' where cliente_id = g_cliente;
    begin
      l_id := pkg_faturacao.criar_rascunho(g_cliente, g_vendedor);
      falhar('deveria recusar cliente inativo');
    exception
      when others then assert_erro(-20001, 'código do erro');
    end;
  end;

  procedure t_itens_calculam_totais is
    l_id number := rascunho_padrao;
    l_f  erp_faturas%rowtype;
  begin
    l_f := fatura(l_id);
    assert_eq(52.00, l_f.total_liquido, 'total líquido');
    assert_eq(6.52, l_f.total_iva, 'total IVA (4.60 + 1.92)');
    assert_eq(58.52, l_f.total, 'total');
    assert_eq('RASCUNHO', l_f.status, 'status');
    assert_true(l_f.numero is null, 'rascunho não tem número');
  end;

  procedure t_mesmo_produto_soma_quantidade is
    l_id   number := rascunho_padrao;
    l_qtd  number;
    l_lin  number;
  begin
    pkg_faturacao.adicionar_item(l_id, g_prod_a, 3);
    select count(*), sum(quantidade) into l_lin, l_qtd
      from erp_fatura_itens where fatura_id = l_id and produto_id = g_prod_a;
    assert_eq(1, l_lin, 'uma linha por produto');
    assert_eq(5, l_qtd, 'quantidade somada');
    assert_eq(50 + 32, fatura(l_id).total_liquido, 'total recalculado');
  end;

  procedure t_preco_congelado_na_linha is
    l_id number := rascunho_padrao;
  begin
    update erp_produtos set preco = 99 where produto_id = g_prod_a;
    assert_eq(52.00, fatura(l_id).total_liquido, 'mudança de preço não altera a fatura');
  end;

  procedure t_remover_item is
    l_id number := rascunho_padrao;
  begin
    pkg_faturacao.remover_item(l_id, g_prod_b);
    assert_eq(20.00, fatura(l_id).total_liquido, 'total sem o produto B');
  end;

  procedure t_emitir_numera_e_baixa_stock is
    l_id1 number := rascunho_padrao;
    l_id2 number;
    l_f   erp_faturas%rowtype;
  begin
    pkg_faturacao.emitir(l_id1, date '2099-03-10');
    l_f := fatura(l_id1);
    assert_eq('EMITIDA', l_f.status, 'status');
    assert_eq('FT 2099/000001', l_f.numero, 'primeiro número do ano');
    assert_eq(8, stock(g_prod_a), 'stock A baixou 2');
    assert_eq(1, stock(g_prod_b), 'stock B baixou 1');

    l_id2 := pkg_faturacao.criar_rascunho(g_cliente, g_vendedor);
    pkg_faturacao.adicionar_item(l_id2, g_prod_a, 1);
    pkg_faturacao.emitir(l_id2, date '2099-03-11');
    assert_eq('FT 2099/000002', fatura(l_id2).numero, 'número seguinte, sem falhas');
  end;

  procedure t_numeracao_reinicia_por_ano is
    l_id1 number := pkg_faturacao.criar_rascunho(g_cliente, g_vendedor);
    l_id2 number := pkg_faturacao.criar_rascunho(g_cliente, g_vendedor);
  begin
    pkg_faturacao.adicionar_item(l_id1, g_prod_a, 1);
    pkg_faturacao.adicionar_item(l_id2, g_prod_a, 1);
    pkg_faturacao.emitir(l_id1, date '2098-12-31');
    pkg_faturacao.emitir(l_id2, date '2099-01-01');
    assert_eq('FT 2098/000001', fatura(l_id1).numero, 'série de 2098');
    assert_eq('FT 2099/000001', fatura(l_id2).numero, 'série de 2099 começa em 1');
  end;

  procedure t_emissao_fora_de_ordem_falha is
    l_id1 number := pkg_faturacao.criar_rascunho(g_cliente, g_vendedor);
    l_id2 number := pkg_faturacao.criar_rascunho(g_cliente, g_vendedor);
  begin
    pkg_faturacao.adicionar_item(l_id1, g_prod_a, 1);
    pkg_faturacao.adicionar_item(l_id2, g_prod_a, 1);
    pkg_faturacao.emitir(l_id1, date '2099-04-10');
    begin
      pkg_faturacao.emitir(l_id2, date '2099-04-09');
      falhar('deveria recusar data anterior à última fatura');
    exception
      when others then assert_erro(-20022, 'código do erro');
    end;
    assert_eq('RASCUNHO', fatura(l_id2).status, 'continua rascunho');
    assert_eq(9, stock(g_prod_a), 'stock da segunda fatura devolvido');
  end;

  procedure t_emitir_sem_itens_falha is
    l_id number := pkg_faturacao.criar_rascunho(g_cliente, g_vendedor);
  begin
    begin
      pkg_faturacao.emitir(l_id);
      falhar('deveria recusar fatura vazia');
    exception
      when others then assert_erro(-20021, 'código do erro');
    end;
  end;

  -- The key atomicity rule: product A has stock, B does not. Nothing may change.
  procedure t_emitir_sem_stock_e_atomico is
    l_id    number := pkg_faturacao.criar_rascunho(g_cliente, g_vendedor);
    l_movs  number;
    l_serie number;
  begin
    pkg_faturacao.adicionar_item(l_id, g_prod_a, 2);
    pkg_faturacao.adicionar_item(l_id, g_prod_b, 5);
    begin
      pkg_faturacao.emitir(l_id, date '2099-05-01');
      falhar('deveria recusar por falta de stock');
    exception
      when others then assert_erro(-20010, 'código do erro');
    end;
    assert_eq('RASCUNHO', fatura(l_id).status, 'continua rascunho');
    assert_eq(10, stock(g_prod_a), 'stock de A devolvido');
    assert_eq(2, stock(g_prod_b), 'stock de B intacto');
    select count(*) into l_movs from erp_mov_estoque where fatura_id = l_id;
    assert_eq(0, l_movs, 'nenhum movimento ficou registado');
    select count(*) into l_serie from erp_series_fatura where ano = 2099;
    assert_eq(0, l_serie, 'nenhum número foi consumido');
  end;

  procedure t_fatura_emitida_nao_aceita_itens is
    l_id number := rascunho_padrao;
  begin
    pkg_faturacao.emitir(l_id);
    begin
      pkg_faturacao.adicionar_item(l_id, g_prod_a, 1);
      falhar('deveria recusar item em fatura emitida');
    exception
      when others then assert_erro(-20020, 'código do erro');
    end;
  end;

  procedure t_pagamento is
    l_id number := rascunho_padrao;
  begin
    begin
      pkg_faturacao.marcar_paga(l_id);
      falhar('rascunho não pode ser pago');
    exception
      when others then assert_erro(-20020, 'pagar rascunho');
    end;

    pkg_faturacao.emitir(l_id, date '2099-06-10');
    begin
      pkg_faturacao.marcar_paga(l_id, date '2099-06-01');
      falhar('pagamento antes da emissão');
    exception
      when others then assert_erro(-20001, 'data de pagamento');
    end;

    pkg_faturacao.marcar_paga(l_id, date '2099-06-20');
    assert_eq('PAGA', fatura(l_id).status, 'status');
  end;

  procedure t_cancelar_devolve_stock is
    l_id number := rascunho_padrao;
    l_f  erp_faturas%rowtype;
  begin
    pkg_faturacao.emitir(l_id);
    pkg_faturacao.cancelar(l_id, 'Cliente desistiu');
    l_f := fatura(l_id);
    assert_eq('CANCELADA', l_f.status, 'status');
    assert_true(l_f.numero is not null, 'número mantém-se na série');
    assert_eq(10, stock(g_prod_a), 'stock A devolvido');
    assert_eq(2, stock(g_prod_b), 'stock B devolvido');
  end;

  procedure t_fatura_paga_nao_cancela is
    l_id number := rascunho_padrao;
  begin
    pkg_faturacao.emitir(l_id);
    pkg_faturacao.marcar_paga(l_id);
    begin
      pkg_faturacao.cancelar(l_id, 'Tentativa');
      falhar('fatura paga não pode ser cancelada');
    exception
      when others then assert_erro(-20020, 'código do erro');
    end;
    assert_eq(8, stock(g_prod_a), 'stock não foi devolvido');
  end;

  procedure t_excluir_rascunho is
    l_id    number := rascunho_padrao;
    l_count number;
  begin
    pkg_faturacao.excluir_rascunho(l_id);
    select count(*) into l_count from erp_fatura_itens where fatura_id = l_id;
    assert_eq(0, l_count, 'itens removidos em cascata');

    l_id := rascunho_padrao;
    pkg_faturacao.emitir(l_id);
    begin
      pkg_faturacao.excluir_rascunho(l_id);
      falhar('fatura emitida não pode ser apagada');
    exception
      when others then assert_erro(-20020, 'código do erro');
    end;
  end;

  ------------------------------------------------------------------------------
  -- Audit
  ------------------------------------------------------------------------------
  procedure t_auditoria_regista_alteracao is
    l_antes  varchar2(4000);
    l_depois varchar2(4000);
    l_user   erp_auditoria.usuario%type;
  begin
    update erp_clientes set cidade = 'Porto' where cliente_id = g_cliente;
    select json_value(valores_antes, '$.cidade' null on error),
           json_value(valores_depois, '$.cidade'),
           usuario
      into l_antes, l_depois, l_user
      from erp_auditoria
     where tabela = 'ERP_CLIENTES' and registro_id = g_cliente and operacao = 'UPDATE';
    assert_true(l_antes is null, 'cidade antes era nula');
    assert_eq('Porto', l_depois, 'cidade depois');
    assert_eq(pkg_auditoria.usuario_atual, l_user, 'utilizador registado');
  end;

  procedure t_auditoria_imutavel is
  begin
    begin
      delete from erp_auditoria;
      falhar('auditoria não pode ser apagada');
    exception
      when others then assert_erro(-20030, 'código do erro');
    end;
  end;

  ------------------------------------------------------------------------------
  -- PKG_SEGURANCA
  ------------------------------------------------------------------------------
  procedure t_autenticacao is
  begin
    insert into erp_usuarios (username, perfil) values ('teste_login', 'VENDEDOR');
    assert_true(not pkg_seguranca.autenticar('TESTE_LOGIN', 'qualquer1'), 'sem senha não entra');

    pkg_seguranca.definir_senha('teste_login', 'Segredo123');
    assert_true(pkg_seguranca.autenticar('teste_login', 'Segredo123'), 'senha certa entra (nome sem maiúsculas)');
    assert_true(not pkg_seguranca.autenticar('TESTE_LOGIN', 'segredo123'), 'senha diferencia maiúsculas');
    assert_true(not pkg_seguranca.autenticar('NINGUEM', 'Segredo123'), 'usuário inexistente');

    update erp_usuarios set ativo = 'N' where username = 'TESTE_LOGIN';
    assert_true(not pkg_seguranca.autenticar('TESTE_LOGIN', 'Segredo123'), 'usuário inativo não entra');
  end;

  procedure t_senha_com_salt is
    l_h1 varchar2(64);
    l_h2 varchar2(64);
  begin
    insert into erp_usuarios (username, perfil) values ('TESTE_A', 'VENDEDOR');
    insert into erp_usuarios (username, perfil) values ('TESTE_B', 'VENDEDOR');
    pkg_seguranca.definir_senha('TESTE_A', 'MesmaSenha1');
    pkg_seguranca.definir_senha('TESTE_B', 'MesmaSenha1');
    select senha_hash into l_h1 from erp_usuarios where username = 'TESTE_A';
    select senha_hash into l_h2 from erp_usuarios where username = 'TESTE_B';
    assert_true(l_h1 <> l_h2, 'senhas iguais geram hashes diferentes');
    assert_true(l_h1 <> 'MesmaSenha1', 'senha não fica em texto puro');
    begin
      pkg_seguranca.definir_senha('TESTE_A', 'curta');
      falhar('deveria recusar senha curta');
    exception
      when others then assert_erro(-20001, 'código do erro');
    end;
  end;

  procedure t_perfil_do_usuario is
  begin
    insert into erp_usuarios (username, perfil)
    select upper(pkg_auditoria.usuario_atual), 'GERENTE' from dual
     where not exists (select 1 from erp_usuarios where username = upper(pkg_auditoria.usuario_atual));
    update erp_usuarios set perfil = 'GERENTE' where username = upper(pkg_auditoria.usuario_atual);
    assert_true(pkg_seguranca.tem_perfil('ADMIN, GERENTE'), 'gerente está na lista');
    assert_true(not pkg_seguranca.tem_perfil('ADMIN'), 'gerente não é admin');
    assert_true(not pkg_seguranca.tem_perfil('GER'), 'não aceita parte do nome');
  end;

  ------------------------------------------------------------------------------
  -- PKG_DASHBOARD
  ------------------------------------------------------------------------------
  procedure t_dashboard_renderiza is
    l_html clob;
    l_f    erp_faturas.fatura_id%type := rascunho_padrao;
  begin
    pkg_faturacao.emitir(l_f);
    l_html := pkg_dashboard.render;
    assert_true(dbms_lob.instr(l_html, 'Receita do mês') > 0, 'cartão de receita');
    assert_true(dbms_lob.instr(l_html, '<svg') > 0, 'gráfico de vendas');
    assert_true(dbms_lob.instr(l_html, 'conic-gradient') > 0, 'gráfico de categorias');
    assert_true(dbms_lob.instr(l_html, 'TESTE Produto A') > 0, 'top produtos');
    assert_eq('1.234,50 €', pkg_dashboard.eur(1234.5), 'formato em euros');
  end;

  procedure t_dashboard_escapa_html is
    l_html clob;
  begin
    update erp_funcionarios set nome = '<img src=x onerror=alert(1)>', data_admissao = sysdate
     where funcionario_id = g_vendedor;
    l_html := pkg_dashboard.render;
    assert_true(dbms_lob.instr(l_html, '&lt;img src=x onerror=alert(1)&gt;') > 0, 'nome aparece escapado');
    assert_true(dbms_lob.instr(l_html, '<img src=x') = 0, 'HTML do usuário nunca é executado');
  end;

  procedure t_cancelar_sem_motivo is
    l_f number := rascunho_padrao;
  begin
    pkg_faturacao.emitir(l_f);
    begin
      pkg_faturacao.cancelar(l_f, '  ');
      falhar('deveria exigir o motivo');
    exception
      when others then assert_erro(-20001, 'motivo obrigatório, com a mensagem de regra');
    end;
    assert_eq('EMITIDA', pkg_fatura_ui.status_de(l_f), 'fatura continua emitida');
  end;

  ------------------------------------------------------------------------------
  -- PKG_FATURA_UI
  ------------------------------------------------------------------------------
  procedure t_tela_fatura_fluxo is
    l_f    number;
    l_html clob;
  begin
    pkg_fatura_ui.processar('CRIAR', l_f, p_cliente_id => g_cliente, p_vendedor_id => g_vendedor);
    assert_eq('RASCUNHO', pkg_fatura_ui.status_de(l_f), 'CRIAR devolve o rascunho');
    pkg_fatura_ui.processar('ADICIONAR', l_f, p_produto_id => g_prod_a, p_quantidade => 2);
    pkg_fatura_ui.processar('ADICIONAR', l_f, p_produto_id => g_prod_b, p_quantidade => 1);
    pkg_fatura_ui.processar('REMOVER', l_f, p_produto_id => g_prod_b);
    pkg_fatura_ui.processar('EMITIR', l_f);
    pkg_fatura_ui.processar('PAGAR', l_f);
    assert_eq('PAGA', pkg_fatura_ui.status_de(l_f), 'fluxo completo até paga');
    l_html := pkg_fatura_ui.render(l_f);
    assert_true(dbms_lob.instr(l_html, 'TESTE Produto A') > 0, 'linha da fatura no HTML');
    assert_true(dbms_lob.instr(l_html, '24,60 €') > 0, 'total com IVA no HTML');
  end;

  procedure t_tela_fatura_excluir is
    l_f number := rascunho_padrao;
  begin
    pkg_fatura_ui.processar('EXCLUIR', l_f);
    assert_true(l_f is null, 'EXCLUIR limpa a fatura da página');
    begin
      pkg_fatura_ui.processar('X', l_f);
      falhar('ação desconhecida deveria falhar');
    exception
      when others then assert_erro(-20001, 'ação desconhecida é recusada');
    end;
    assert_eq('Fatura sem itens.', pkg_fatura_ui.mensagem_de_erro(-20021, 'ORA-20021: Fatura sem itens.'),
              'mensagem de regra sem o prefixo ORA');
    assert_true(pkg_fatura_ui.mensagem_de_erro(-1, 'ORA-00001: unique constraint') is null,
                'erro técnico não vira mensagem para o usuário');
  end;

  procedure t_datas_obrigatorias is
    l_id number := rascunho_padrao;
  begin
    begin
      pkg_estoque.registrar_entrada(g_prod_a, 1, 'Compra', p_data => null);
      falhar('deveria exigir a data do movimento');
    exception
      when others then assert_erro(-20001, 'data do movimento');
    end;
    begin
      pkg_faturacao.emitir(l_id, null);
      falhar('deveria exigir a data de emissão');
    exception
      when others then assert_erro(-20001, 'data de emissão');
    end;
    assert_eq('RASCUNHO', fatura(l_id).status, 'continua rascunho');

    pkg_faturacao.emitir(l_id);
    begin
      pkg_faturacao.marcar_paga(l_id, null);
      falhar('deveria exigir a data de pagamento');
    exception
      when others then assert_erro(-20001, 'data de pagamento');
    end;
    assert_eq('EMITIDA', fatura(l_id).status, 'continua emitida');
  end;

  procedure t_campos_obrigatorios is
    l_id number;
  begin
    begin
      l_id := pkg_faturacao.criar_rascunho(null, g_vendedor);
      falhar('deveria exigir o cliente');
    exception
      when others then assert_erro(-20001, 'cliente');
    end;
    begin
      l_id := pkg_faturacao.criar_rascunho(g_cliente, null);
      falhar('deveria exigir o vendedor');
    exception
      when others then assert_erro(-20001, 'vendedor');
    end;
    l_id := pkg_faturacao.criar_rascunho(g_cliente, g_vendedor);
    begin
      pkg_faturacao.adicionar_item(l_id, null, 1);
      falhar('deveria exigir o produto');
    exception
      when others then assert_erro(-20001, 'produto');
    end;
    begin
      pkg_faturacao.remover_item(l_id, g_prod_a);
      falhar('deveria recusar produto que não está na fatura');
    exception
      when others then assert_erro(-20002, 'produto fora da fatura');
    end;
  end;

  procedure t_dashboard_vendas_gratis is
    l_f    number;
    l_html clob;
  begin
    update erp_produtos set preco = 0 where produto_id = g_prod_a;
    l_f := pkg_faturacao.criar_rascunho(g_cliente, g_vendedor);
    pkg_faturacao.adicionar_item(l_f, g_prod_a, 1);
    pkg_faturacao.emitir(l_f);
    l_html := pkg_dashboard.render;
    assert_true(dbms_lob.instr(l_html, 'Top produtos') > 0, 'renderiza sem dividir por zero');
  end;

  procedure t_tela_fatura_vendedor_e_notas is
    l_user varchar2(100) := upper(pkg_auditoria.usuario_atual);
    l_f    number := rascunho_padrao;
  begin
    insert into erp_usuarios (username, perfil)
    select l_user, 'VENDEDOR' from dual
     where not exists (select 1 from erp_usuarios where username = l_user);
    update erp_funcionarios set username = l_user where funcionario_id = g_vendedor;
    insert into erp_funcionarios (nome, email, username, cargo_id, departamento_id, salario, data_admissao)
    select 'TESTE Segundo', 'segundo@vendedor.example', l_user, cargo_id, departamento_id, salario, data_admissao
      from erp_funcionarios where funcionario_id = g_vendedor;
    assert_true(pkg_fatura_ui.vendedor_do_usuario is not null, 'login com dois funcionários');

    pkg_faturacao.emitir(l_f);
    pkg_faturacao.cancelar(l_f, 'Motivo <b>');
    assert_true(dbms_lob.instr(pkg_fatura_ui.render(l_f), 'Cancelada: Motivo &lt;b&gt;') > 0,
                'motivo aparece escapado');
  end;

  ------------------------------------------------------------------------------
  -- Runner: every test in its own savepoint, always rolled back.
  ------------------------------------------------------------------------------
  procedure executar (p_nome varchar2, p_n pls_integer) is
  begin
    g_total := g_total + 1;
    savepoint antes_do_teste;
    begin
      criar_fixtures;
      case p_n
        when  1 then t_entrada_aumenta_stock;
        when  2 then t_saida_diminui_stock;
        when  3 then t_saida_sem_stock_falha;
        when  4 then t_quantidade_invalida_falha;
        when  5 then t_alerta_stock_minimo;
        when  6 then t_movimentos_imutaveis;
        when  7 then t_calculo_iva_arredonda;
        when  8 then t_rascunho_cliente_inativo_falha;
        when  9 then t_itens_calculam_totais;
        when 10 then t_mesmo_produto_soma_quantidade;
        when 11 then t_preco_congelado_na_linha;
        when 12 then t_remover_item;
        when 13 then t_emitir_numera_e_baixa_stock;
        when 14 then t_numeracao_reinicia_por_ano;
        when 15 then t_emitir_sem_itens_falha;
        when 16 then t_emitir_sem_stock_e_atomico;
        when 17 then t_fatura_emitida_nao_aceita_itens;
        when 18 then t_pagamento;
        when 19 then t_cancelar_devolve_stock;
        when 20 then t_fatura_paga_nao_cancela;
        when 21 then t_excluir_rascunho;
        when 22 then t_auditoria_regista_alteracao;
        when 23 then t_auditoria_imutavel;
        when 24 then t_emissao_fora_de_ordem_falha;
        when 25 then t_autenticacao;
        when 26 then t_senha_com_salt;
        when 27 then t_perfil_do_usuario;
        when 28 then t_dashboard_renderiza;
        when 29 then t_dashboard_escapa_html;
        when 30 then t_tela_fatura_fluxo;
        when 31 then t_tela_fatura_excluir;
        when 32 then t_cancelar_sem_motivo;
        when 33 then t_datas_obrigatorias;
        when 34 then t_campos_obrigatorios;
        when 35 then t_dashboard_vendas_gratis;
        when 36 then t_tela_fatura_vendedor_e_notas;
      end case;
      dbms_output.put_line('  ok     ' || p_nome);
    exception
      when others then
        g_falhas := g_falhas + 1;
        dbms_output.put_line('  FALHA  ' || p_nome || ' -> ' || sqlerrm);
    end;
    rollback to antes_do_teste;
  end;

begin
  dbms_output.put_line('PKG_ESTOQUE');
  executar('entrada aumenta o stock e regista movimento', 1);
  executar('saída diminui o stock', 2);
  executar('saída maior que o stock é recusada', 3);
  executar('quantidade zero, negativa, decimal ou nula é recusada', 4);
  executar('alerta de stock mínimo', 5);
  executar('movimentos de stock são imutáveis', 6);

  dbms_output.put_line('PKG_FATURACAO');
  executar('IVA arredonda ao cêntimo', 7);
  executar('cliente inativo não recebe faturas', 8);
  executar('itens calculam totais e IVA', 9);
  executar('mesmo produto soma quantidade na mesma linha', 10);
  executar('preço fica congelado na linha', 11);
  executar('remover item recalcula totais', 12);
  executar('emitir numera em sequência e baixa o stock', 13);
  executar('numeração reinicia a cada ano', 14);
  executar('data anterior à última fatura é recusada', 24);
  executar('fatura sem itens não é emitida', 15);
  executar('falta de stock: emissão é tudo ou nada', 16);
  executar('fatura emitida não aceita itens', 17);
  executar('pagamento só depois de emitida e na data certa', 18);
  executar('cancelar devolve o stock e mantém o número', 19);
  executar('fatura paga não pode ser cancelada', 20);
  executar('só rascunhos podem ser apagados', 21);
  executar('datas nulas são recusadas', 33);
  executar('cliente, vendedor e produto são obrigatórios', 34);

  dbms_output.put_line('PKG_AUDITORIA');
  executar('alteração fica auditada com antes, depois e utilizador', 22);
  executar('auditoria é imutável', 23);

  dbms_output.put_line('PKG_SEGURANCA');
  executar('login: senha certa, errada, inexistente e inativo', 25);
  executar('senhas com salt e tamanho mínimo', 26);
  executar('perfil do usuário para as autorizações', 27);

  dbms_output.put_line('PKG_DASHBOARD');
  executar('dashboard mostra cartões, gráficos e listas', 28);
  executar('dashboard escapa HTML vindo do banco', 29);
  executar('dashboard aceita vendas a preço zero', 35);

  dbms_output.put_line('PKG_FATURA_UI');
  executar('tela de fatura: criar, itens, emitir, pagar', 30);
  executar('tela de fatura: excluir rascunho e ação inválida', 31);
  executar('cancelar sem motivo devolve a mensagem de regra', 32);
  executar('tela de fatura: vendedor do login e observações', 36);

  dbms_output.put_line(g_total - g_falhas || '/' || g_total || ' testes passaram.');
  if g_falhas > 0 then
    raise_application_error(-20998, g_falhas || ' teste(s) falharam.');
  end if;
end;
/
