--------------------------------------------------------------------------------
-- Enterprise ERP (Oracle APEX)
-- 02_packages.sql: business rules in PL/SQL.
--
-- The APEX pages only call these packages. Keeping the rules in the database
-- means any client (APEX, ORDS REST, a script) gets the same validation.
--
-- Error codes (raise_application_error):
--   -20001 invalid argument          -20010 insufficient stock
--   -20002 record not found          -20020 invalid invoice status
--                                    -20021 invoice without lines
--                                    -20022 issue date before the last issued invoice
--   Raised by the triggers (03_triggers.sql):
--   -20030 audit log is immutable    -20031 stock ledger is immutable
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
-- PKG_AUDITORIA
--------------------------------------------------------------------------------
create or replace package pkg_auditoria authid definer as

  /**
   * Who is acting: the APEX user when the call comes from the app,
   * otherwise the database session user (scripts, jobs, tests).
   */
  function usuario_atual return varchar2;

  /**
   * Writes one audit row. Called by the audit triggers.
   * It is NOT an autonomous transaction on purpose: if the change rolls back,
   * its audit row rolls back too, so the log never shows changes that did not happen.
   *
   * @param p_tabela      table name
   * @param p_registro_id primary key of the changed row
   * @param p_operacao    INSERT, UPDATE or DELETE
   * @param p_antes       row before the change as JSON (null on INSERT)
   * @param p_depois      row after the change as JSON (null on DELETE)
   */
  procedure registrar (
    p_tabela      in varchar2,
    p_registro_id in number,
    p_operacao    in varchar2,
    p_antes       in clob,
    p_depois      in clob
  );

end pkg_auditoria;
/

create or replace package body pkg_auditoria as

  function usuario_atual return varchar2 is
  begin
    return coalesce(sys_context('APEX$SESSION', 'APP_USER'), sys_context('USERENV', 'SESSION_USER'));
  end usuario_atual;

  procedure registrar (
    p_tabela      in varchar2,
    p_registro_id in number,
    p_operacao    in varchar2,
    p_antes       in clob,
    p_depois      in clob
  ) is
  begin
    insert into erp_auditoria (tabela, registro_id, operacao, valores_antes, valores_depois, usuario)
    values (upper(p_tabela), p_registro_id, p_operacao, p_antes, p_depois, usuario_atual);
  end registrar;

end pkg_auditoria;
/

--------------------------------------------------------------------------------
-- PKG_ESTOQUE
--------------------------------------------------------------------------------
create or replace package pkg_estoque authid definer as

  c_err_argumento    constant pls_integer := -20001;
  c_err_nao_existe   constant pls_integer := -20002;
  c_err_insuficiente constant pls_integer := -20010;

  e_stock_insuficiente exception;
  pragma exception_init(e_stock_insuficiente, -20010);

  /**
   * Adds stock and records an ENTRADA movement.
   *
   * @param p_produto_id product
   * @param p_quantidade quantity, must be > 0
   * @param p_motivo     reason shown in the stock ledger
   * @param p_fatura_id  invoice that caused the movement, if any
   * @param p_data       movement date (defaults to now; the seed uses past dates)
   */
  procedure registrar_entrada (
    p_produto_id in number,
    p_quantidade in number,
    p_motivo     in varchar2,
    p_fatura_id  in number default null,
    p_data       in date   default sysdate
  );

  /**
   * Removes stock and records a SAIDA movement.
   * Raises -20010 (e_stock_insuficiente) when stock would go negative.
   */
  procedure registrar_saida (
    p_produto_id in number,
    p_quantidade in number,
    p_motivo     in varchar2,
    p_fatura_id  in number default null,
    p_data       in date   default sysdate
  );

  /** True when the product is at or below its minimum stock. */
  function abaixo_do_minimo (p_produto_id in number) return boolean;

end pkg_estoque;
/

create or replace package body pkg_estoque as

  -- Single path for every stock change: lock, validate, update, log.
  procedure movimentar (
    p_produto_id in number,
    p_tipo       in varchar2,
    p_quantidade in number,
    p_motivo     in varchar2,
    p_fatura_id  in number,
    p_data       in date
  ) is
    l_stock erp_produtos.stock_atual%type;
    l_nome  erp_produtos.nome%type;
    l_delta number;
  begin
    if p_quantidade is null or p_quantidade <= 0 or p_quantidade <> trunc(p_quantidade) then
      raise_application_error(c_err_argumento, 'A quantidade deve ser um inteiro maior que zero.');
    end if;
    if trim(p_motivo) is null then
      raise_application_error(c_err_argumento, 'O motivo do movimento é obrigatório.');
    end if;
    if p_data is null then
      raise_application_error(c_err_argumento, 'A data do movimento é obrigatória.');
    end if;

    -- FOR UPDATE serialises concurrent sales of the same product, so two
    -- sessions cannot both read the same stock and oversell it.
    begin
      select stock_atual, nome
        into l_stock, l_nome
        from erp_produtos
       where produto_id = p_produto_id
         for update;
    exception
      when no_data_found then
        raise_application_error(c_err_nao_existe, 'Produto ' || p_produto_id || ' não existe.');
    end;

    l_delta := case p_tipo when 'ENTRADA' then p_quantidade else -p_quantidade end;

    if l_stock + l_delta < 0 then
      raise_application_error(
        c_err_insuficiente,
        'Stock insuficiente para "' || l_nome || '": disponível ' || l_stock || ', pedido ' || p_quantidade || '.'
      );
    end if;

    update erp_produtos
       set stock_atual = stock_atual + l_delta
     where produto_id = p_produto_id;

    insert into erp_mov_estoque (produto_id, tipo, quantidade, motivo, fatura_id, data_mov, usuario)
    values (p_produto_id, p_tipo, p_quantidade, p_motivo, p_fatura_id, p_data, pkg_auditoria.usuario_atual);
  end movimentar;

  procedure registrar_entrada (
    p_produto_id in number,
    p_quantidade in number,
    p_motivo     in varchar2,
    p_fatura_id  in number default null,
    p_data       in date   default sysdate
  ) is
  begin
    movimentar(p_produto_id, 'ENTRADA', p_quantidade, p_motivo, p_fatura_id, p_data);
  end registrar_entrada;

  procedure registrar_saida (
    p_produto_id in number,
    p_quantidade in number,
    p_motivo     in varchar2,
    p_fatura_id  in number default null,
    p_data       in date   default sysdate
  ) is
  begin
    movimentar(p_produto_id, 'SAIDA', p_quantidade, p_motivo, p_fatura_id, p_data);
  end registrar_saida;

  function abaixo_do_minimo (p_produto_id in number) return boolean is
    l_abaixo number;
  begin
    select case when stock_atual <= stock_minimo then 1 else 0 end
      into l_abaixo
      from erp_produtos
     where produto_id = p_produto_id;
    return l_abaixo = 1;
  exception
    when no_data_found then
      raise_application_error(c_err_nao_existe, 'Produto ' || p_produto_id || ' não existe.');
  end abaixo_do_minimo;

end pkg_estoque;
/

--------------------------------------------------------------------------------
-- PKG_FATURACAO
--------------------------------------------------------------------------------
create or replace package pkg_faturacao authid definer as

  c_err_argumento  constant pls_integer := -20001;
  c_err_nao_existe constant pls_integer := -20002;
  c_err_status     constant pls_integer := -20020;
  c_err_sem_itens  constant pls_integer := -20021;

  e_status_invalido exception;
  pragma exception_init(e_status_invalido, -20020);

  e_fatura_sem_itens exception;
  pragma exception_init(e_fatura_sem_itens, -20021);

  c_err_cronologia constant pls_integer := -20022;

  /**
   * VAT for one amount, rounded to cents (half up), as done per invoice line.
   *
   * @param p_valor    net amount
   * @param p_taxa_iva VAT rate in percent
   * @return VAT amount
   */
  function calcular_iva (p_valor in number, p_taxa_iva in number) return number deterministic;

  /**
   * Creates a draft invoice (the sales order). Drafts have no number yet.
   *
   * @return the new fatura_id
   */
  function criar_rascunho (
    p_cliente_id  in number,
    p_vendedor_id in number,
    p_observacoes in varchar2 default null
  ) return number;

  /**
   * Adds a product to a draft. Price and VAT are copied from the product.
   * Adding a product already on the invoice increases its quantity.
   */
  procedure adicionar_item (
    p_fatura_id  in number,
    p_produto_id in number,
    p_quantidade in number
  );

  /** Removes a product line from a draft. */
  procedure remover_item (p_fatura_id in number, p_produto_id in number);

  /** Deletes a draft. Issued invoices are never deleted, only cancelled. */
  procedure excluir_rascunho (p_fatura_id in number);

  /**
   * Issues a draft: assigns the next gap-free number for the year, sets the
   * issue date and takes every line out of stock. All or nothing: if any
   * product lacks stock, nothing changes and -20010 is raised.
   * Numbers must follow issue dates, so an issue date earlier than the
   * last invoice of the year is refused with -20022.
   *
   * @param p_data issue date (defaults to now; the seed uses past dates)
   */
  procedure emitir (p_fatura_id in number, p_data in date default sysdate);

  /** Marks an issued invoice as paid. */
  procedure marcar_paga (p_fatura_id in number, p_data in date default sysdate);

  /**
   * Cancels an issued (unpaid) invoice and returns its goods to stock.
   * Paid invoices cannot be cancelled: in real life that needs a credit note.
   */
  procedure cancelar (p_fatura_id in number, p_motivo in varchar2);

end pkg_faturacao;
/

create or replace package body pkg_faturacao as

  -- Locks the invoice row and returns its status, so status checks and the
  -- change that follows cannot race with another session.
  function status_com_lock (p_fatura_id in number) return varchar2 is
    l_status erp_faturas.status%type;
  begin
    select status into l_status
      from erp_faturas
     where fatura_id = p_fatura_id
       for update;
    return l_status;
  exception
    when no_data_found then
      raise_application_error(c_err_nao_existe, 'Fatura ' || p_fatura_id || ' não existe.');
  end status_com_lock;

  procedure exigir_status (p_fatura_id in number, p_esperado in varchar2) is
    l_status erp_faturas.status%type := status_com_lock(p_fatura_id);
  begin
    if l_status <> p_esperado then
      raise_application_error(
        c_err_status,
        'Operação inválida: a fatura está ' || l_status || ', esperado ' || p_esperado || '.'
      );
    end if;
  end exigir_status;

  procedure recalcular_totais (p_fatura_id in number) is
  begin
    update erp_faturas f
       set (total_liquido, total_iva) = (
             select nvl(sum(i.valor_liquido), 0), nvl(sum(i.valor_iva), 0)
               from erp_fatura_itens i
              where i.fatura_id = f.fatura_id),
           total = (
             select nvl(sum(i.valor_liquido + i.valor_iva), 0)
               from erp_fatura_itens i
              where i.fatura_id = f.fatura_id)
     where f.fatura_id = p_fatura_id;
  end recalcular_totais;

  -- Gap-free numbering: a sequence loses numbers on rollback, which invoice
  -- law does not allow. The UPDATE locks the year row until commit, so
  -- concurrent issues wait in line instead of getting the same number.
  function proximo_numero (p_ano in number, p_data in date) return number is
    l_seq    number;
    l_ultima date;
  begin
    update erp_series_fatura
       set ultimo_numero = ultimo_numero + 1
     where ano = p_ano
     returning ultimo_numero into l_seq;

    if sql%rowcount = 0 then
      begin
        insert into erp_series_fatura (ano, ultimo_numero) values (p_ano, 1);
        l_seq := 1;
      exception
        when dup_val_on_index then
          -- Another session created the year first: take the next number from it.
          update erp_series_fatura
             set ultimo_numero = ultimo_numero + 1
           where ano = p_ano
           returning ultimo_numero into l_seq;
      end;
    end if;

    -- Checked while holding the year lock, so no other issue can slip in between.
    select max(data_emissao) into l_ultima
      from erp_faturas
     where ano = p_ano and sequencial is not null;
    if p_data < l_ultima then
      raise_application_error(
        c_err_cronologia,
        'A data de emissão não pode ser anterior à última fatura emitida (' || to_char(l_ultima, 'DD/MM/YYYY HH24:MI') || ').'
      );
    end if;

    return l_seq;
  end proximo_numero;

  function calcular_iva (p_valor in number, p_taxa_iva in number) return number deterministic is
  begin
    return round(p_valor * p_taxa_iva / 100, 2);
  end calcular_iva;

  function criar_rascunho (
    p_cliente_id  in number,
    p_vendedor_id in number,
    p_observacoes in varchar2 default null
  ) return number is
    l_fatura_id erp_faturas.fatura_id%type;
    l_ativo     char(1);
  begin
    if p_cliente_id is null then
      raise_application_error(c_err_argumento, 'O cliente é obrigatório.');
    end if;
    if p_vendedor_id is null then
      raise_application_error(c_err_argumento, 'O vendedor é obrigatório.');
    end if;

    begin
      select ativo into l_ativo from erp_clientes where cliente_id = p_cliente_id;
    exception
      when no_data_found then
        raise_application_error(c_err_nao_existe, 'Cliente ' || p_cliente_id || ' não existe.');
    end;
    if l_ativo <> 'S' then
      raise_application_error(c_err_argumento, 'Cliente inativo não pode receber faturas.');
    end if;

    begin
      select ativo into l_ativo from erp_funcionarios where funcionario_id = p_vendedor_id;
    exception
      when no_data_found then
        raise_application_error(c_err_nao_existe, 'Vendedor ' || p_vendedor_id || ' não existe.');
    end;
    if l_ativo <> 'S' then
      raise_application_error(c_err_argumento, 'Vendedor inativo não pode emitir faturas.');
    end if;

    insert into erp_faturas (cliente_id, vendedor_id, observacoes)
    values (p_cliente_id, p_vendedor_id, p_observacoes)
    returning fatura_id into l_fatura_id;

    return l_fatura_id;
  end criar_rascunho;

  procedure adicionar_item (
    p_fatura_id  in number,
    p_produto_id in number,
    p_quantidade in number
  ) is
    l_preco erp_produtos.preco%type;
    l_iva   erp_produtos.taxa_iva%type;
    l_ativo erp_produtos.ativo%type;
  begin
    if p_produto_id is null then
      raise_application_error(c_err_argumento, 'O produto é obrigatório.');
    end if;
    if p_quantidade is null or p_quantidade <= 0 or p_quantidade <> trunc(p_quantidade) then
      raise_application_error(c_err_argumento, 'A quantidade deve ser um inteiro maior que zero.');
    end if;

    exigir_status(p_fatura_id, 'RASCUNHO');

    begin
      select preco, taxa_iva, ativo
        into l_preco, l_iva, l_ativo
        from erp_produtos
       where produto_id = p_produto_id;
    exception
      when no_data_found then
        raise_application_error(c_err_nao_existe, 'Produto ' || p_produto_id || ' não existe.');
    end;
    if l_ativo <> 'S' then
      raise_application_error(c_err_argumento, 'Produto inativo não pode ser vendido.');
    end if;

    -- Stock is not reserved here: a draft is only an intention. Stock is
    -- checked and taken when the invoice is issued.
    merge into erp_fatura_itens i
    using (select p_fatura_id fatura_id, p_produto_id produto_id from dual) s
       on (i.fatura_id = s.fatura_id and i.produto_id = s.produto_id)
     when matched then update set
          i.quantidade    = i.quantidade + p_quantidade,
          i.valor_liquido = (i.quantidade + p_quantidade) * i.preco_unitario,
          i.valor_iva     = calcular_iva((i.quantidade + p_quantidade) * i.preco_unitario, i.taxa_iva)
     when not matched then insert
          (fatura_id, produto_id, quantidade, preco_unitario, taxa_iva, valor_liquido, valor_iva)
          values (p_fatura_id, p_produto_id, p_quantidade, l_preco, l_iva,
                  p_quantidade * l_preco, calcular_iva(p_quantidade * l_preco, l_iva));

    recalcular_totais(p_fatura_id);
  end adicionar_item;

  procedure remover_item (p_fatura_id in number, p_produto_id in number) is
  begin
    exigir_status(p_fatura_id, 'RASCUNHO');

    delete from erp_fatura_itens
     where fatura_id = p_fatura_id
       and produto_id = p_produto_id;

    if sql%rowcount = 0 then
      raise_application_error(c_err_nao_existe, 'O produto não está nesta fatura.');
    end if;

    recalcular_totais(p_fatura_id);
  end remover_item;

  procedure excluir_rascunho (p_fatura_id in number) is
  begin
    exigir_status(p_fatura_id, 'RASCUNHO');
    -- Lines go with it through ON DELETE CASCADE.
    delete from erp_faturas where fatura_id = p_fatura_id;
  end excluir_rascunho;

  procedure emitir (p_fatura_id in number, p_data in date default sysdate) is
    l_ano    number(4) := extract(year from p_data);
    l_seq    number;
    l_itens  number;
  begin
    -- A caller that catches our error and carries on must not be left with a
    -- half-issued invoice (some products taken out of stock, others not).
    savepoint antes_de_emitir;

    if p_data is null then
      raise_application_error(c_err_argumento, 'A data de emissão é obrigatória.');
    end if;

    exigir_status(p_fatura_id, 'RASCUNHO');

    select count(*) into l_itens from erp_fatura_itens where fatura_id = p_fatura_id;
    if l_itens = 0 then
      raise_application_error(c_err_sem_itens, 'Não é possível emitir uma fatura sem itens.');
    end if;

    -- Stock goes first: if a product is short we fail before using a number.
    for item in (
      select produto_id, quantidade
        from erp_fatura_itens
       where fatura_id = p_fatura_id
       order by produto_id  -- fixed lock order avoids deadlocks between two invoices
    ) loop
      pkg_estoque.registrar_saida(
        p_produto_id => item.produto_id,
        p_quantidade => item.quantidade,
        p_motivo     => 'Emissão de fatura',
        p_fatura_id  => p_fatura_id,
        p_data       => p_data
      );
    end loop;

    l_seq := proximo_numero(l_ano, p_data);

    update erp_faturas
       set status       = 'EMITIDA',
           ano          = l_ano,
           sequencial   = l_seq,
           numero       = 'FT ' || l_ano || '/' || lpad(l_seq, 6, '0'),
           data_emissao = p_data
     where fatura_id = p_fatura_id;
  exception
    when others then
      rollback to antes_de_emitir;
      raise;
  end emitir;

  procedure marcar_paga (p_fatura_id in number, p_data in date default sysdate) is
    l_emissao erp_faturas.data_emissao%type;
  begin
    if p_data is null then
      raise_application_error(c_err_argumento, 'A data de pagamento é obrigatória.');
    end if;

    exigir_status(p_fatura_id, 'EMITIDA');

    select data_emissao into l_emissao from erp_faturas where fatura_id = p_fatura_id;
    if p_data < trunc(l_emissao) then
      raise_application_error(c_err_argumento, 'A data de pagamento não pode ser anterior à emissão.');
    end if;

    update erp_faturas
       set status = 'PAGA',
           data_pagamento = p_data
     where fatura_id = p_fatura_id;
  end marcar_paga;

  procedure cancelar (p_fatura_id in number, p_motivo in varchar2) is
  begin
    -- Set first: the handler below rolls back to it, whatever check fails.
    savepoint antes_de_cancelar;

    if trim(p_motivo) is null then
      raise_application_error(c_err_argumento, 'O motivo do cancelamento é obrigatório.');
    end if;

    exigir_status(p_fatura_id, 'EMITIDA');

    for item in (
      select produto_id, quantidade
        from erp_fatura_itens
       where fatura_id = p_fatura_id
       order by produto_id
    ) loop
      pkg_estoque.registrar_entrada(
        p_produto_id => item.produto_id,
        p_quantidade => item.quantidade,
        p_motivo     => 'Cancelamento de fatura: ' || substr(p_motivo, 1, 150),
        p_fatura_id  => p_fatura_id
      );
    end loop;

    -- The number stays assigned: cancelled invoices keep their place in the series.
    update erp_faturas
       set status = 'CANCELADA',
           observacoes = substr(trim(observacoes || ' Cancelada: ' || p_motivo), 1, 500)
     where fatura_id = p_fatura_id;
  exception
    when others then
      rollback to antes_de_cancelar;
      raise;
  end cancelar;

end pkg_faturacao;
/

--------------------------------------------------------------------------------
-- PKG_SEGURANCA
--------------------------------------------------------------------------------
create or replace package pkg_seguranca authid definer as

  c_err_argumento constant pls_integer := -20001;
  c_err_nao_existe constant pls_integer := -20002;

  /**
   * Hashes a password: SHA-256 over salt + password, repeated so a stolen
   * table is slow to brute-force. STANDARD_HASH needs no extra grants, which
   * matters on apex.oracle.com where DBMS_CRYPTO is not available.
   *
   * @param p_senha plain-text password
   * @param p_salt  per-user salt (hex)
   * @return 64-char hex hash
   */
  function hash_senha (p_senha in varchar2, p_salt in varchar2) return varchar2;

  /**
   * Sets a user's password with a fresh salt. Minimum 8 characters.
   */
  procedure definir_senha (p_username in varchar2, p_senha in varchar2);

  /**
   * APEX custom authentication function: true when the user exists, is
   * active and the password matches. Unknown users still pay the hashing
   * cost, so response time does not reveal which usernames exist.
   */
  function autenticar (p_username in varchar2, p_password in varchar2) return boolean;

  /**
   * True when the signed-in APEX user has one of the given roles.
   * Used by the APEX authorization schemes.
   *
   * @param p_perfis comma-separated roles, e.g. 'ADMIN,GERENTE'
   */
  function tem_perfil (p_perfis in varchar2) return boolean;

end pkg_seguranca;
/

create or replace package body pkg_seguranca as

  c_iteracoes constant pls_integer := 1000;

  function hash_senha (p_senha in varchar2, p_salt in varchar2) return varchar2 is
    l_hash varchar2(32767) := p_salt || p_senha;
  begin
    for i in 1 .. c_iteracoes loop
      select rawtohex(standard_hash(l_hash || p_salt, 'SHA256')) into l_hash from dual;
    end loop;
    return l_hash;
  end hash_senha;

  procedure definir_senha (p_username in varchar2, p_senha in varchar2) is
    -- The salt only has to be unique per user, not secret.
    l_salt varchar2(32) := rawtohex(sys_guid());
  begin
    if p_senha is null or length(p_senha) < 8 then
      raise_application_error(c_err_argumento, 'A senha deve ter pelo menos 8 caracteres.');
    end if;

    update erp_usuarios
       set senha_salt = l_salt,
           senha_hash = hash_senha(p_senha, l_salt)
     where username = upper(trim(p_username));

    if sql%rowcount = 0 then
      raise_application_error(c_err_nao_existe, 'Usuário ' || p_username || ' não existe.');
    end if;
  end definir_senha;

  function autenticar (p_username in varchar2, p_password in varchar2) return boolean is
    l_hash  erp_usuarios.senha_hash%type;
    l_salt  erp_usuarios.senha_salt%type;
    l_ativo erp_usuarios.ativo%type;
    l_lixo  varchar2(64);
  begin
    begin
      select senha_hash, senha_salt, ativo
        into l_hash, l_salt, l_ativo
        from erp_usuarios
       where username = upper(trim(p_username));
    exception
      when no_data_found then
        l_hash := null;
    end;

    if l_hash is null then
      l_lixo := hash_senha(p_password, 'x');  -- same cost as a real check
      return false;
    end if;

    return l_ativo = 'S' and hash_senha(p_password, l_salt) = l_hash;
  end autenticar;

  function tem_perfil (p_perfis in varchar2) return boolean is
    l_existe number;
  begin
    select count(*)
      into l_existe
      from erp_usuarios
     where username = upper(pkg_auditoria.usuario_atual)
       and ativo = 'S'
       and instr(',' || upper(replace(p_perfis, ' ')) || ',', ',' || perfil || ',') > 0;
    return l_existe > 0;
  end tem_perfil;

end pkg_seguranca;
/
