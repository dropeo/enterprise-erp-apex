--------------------------------------------------------------------------------
-- Enterprise ERP (Oracle APEX)
-- 03_triggers.sql: audit triggers and data normalisation.
--
-- Triggers only audit and normalise. Business rules live in the packages,
-- where they are visible and testable, not hidden in triggers.
--------------------------------------------------------------------------------

-- Usernames must match APEX :APP_USER, which is always upper case.
create or replace trigger erp_usuarios_biu
before insert or update of username on erp_usuarios
for each row
begin
  :new.username := upper(trim(:new.username));
end;
/

--------------------------------------------------------------------------------
-- Audit triggers: one per audited table. JSON snapshots keep the log
-- schema-agnostic, so adding a column does not need an audit table change.
--------------------------------------------------------------------------------
create or replace trigger erp_usuarios_aud
after insert or update or delete on erp_usuarios
for each row
declare
  l_antes  clob;
  l_depois clob;
begin
  if updating or deleting then
    select json_object('username' value :old.username, 'perfil' value :old.perfil, 'ativo' value :old.ativo)
      into l_antes from dual;
  end if;
  if inserting or updating then
    select json_object('username' value :new.username, 'perfil' value :new.perfil, 'ativo' value :new.ativo)
      into l_depois from dual;
  end if;
  pkg_auditoria.registrar(
    'ERP_USUARIOS',
    coalesce(:new.usuario_id, :old.usuario_id),
    case when inserting then 'INSERT' when updating then 'UPDATE' else 'DELETE' end,
    l_antes,
    l_depois
  );
end;
/

create or replace trigger erp_funcionarios_aud
after insert or update or delete on erp_funcionarios
for each row
declare
  l_antes  clob;
  l_depois clob;
begin
  if updating or deleting then
    select json_object('nome' value :old.nome, 'email' value :old.email, 'cargo_id' value :old.cargo_id,
                       'departamento_id' value :old.departamento_id, 'salario' value :old.salario,
                       'ativo' value :old.ativo)
      into l_antes from dual;
  end if;
  if inserting or updating then
    select json_object('nome' value :new.nome, 'email' value :new.email, 'cargo_id' value :new.cargo_id,
                       'departamento_id' value :new.departamento_id, 'salario' value :new.salario,
                       'ativo' value :new.ativo)
      into l_depois from dual;
  end if;
  pkg_auditoria.registrar(
    'ERP_FUNCIONARIOS',
    coalesce(:new.funcionario_id, :old.funcionario_id),
    case when inserting then 'INSERT' when updating then 'UPDATE' else 'DELETE' end,
    l_antes,
    l_depois
  );
end;
/

create or replace trigger erp_clientes_aud
after insert or update or delete on erp_clientes
for each row
declare
  l_antes  clob;
  l_depois clob;
begin
  if updating or deleting then
    select json_object('nome' value :old.nome, 'nif' value :old.nif, 'email' value :old.email,
                       'telefone' value :old.telefone, 'cidade' value :old.cidade, 'ativo' value :old.ativo)
      into l_antes from dual;
  end if;
  if inserting or updating then
    select json_object('nome' value :new.nome, 'nif' value :new.nif, 'email' value :new.email,
                       'telefone' value :new.telefone, 'cidade' value :new.cidade, 'ativo' value :new.ativo)
      into l_depois from dual;
  end if;
  pkg_auditoria.registrar(
    'ERP_CLIENTES',
    coalesce(:new.cliente_id, :old.cliente_id),
    case when inserting then 'INSERT' when updating then 'UPDATE' else 'DELETE' end,
    l_antes,
    l_depois
  );
end;
/

create or replace trigger erp_produtos_aud
after insert or update or delete on erp_produtos
for each row
declare
  l_antes  clob;
  l_depois clob;
begin
  if updating or deleting then
    select json_object('sku' value :old.sku, 'nome' value :old.nome, 'categoria_id' value :old.categoria_id,
                       'preco' value :old.preco, 'custo' value :old.custo, 'taxa_iva' value :old.taxa_iva,
                       'stock_atual' value :old.stock_atual, 'stock_minimo' value :old.stock_minimo,
                       'ativo' value :old.ativo)
      into l_antes from dual;
  end if;
  if inserting or updating then
    select json_object('sku' value :new.sku, 'nome' value :new.nome, 'categoria_id' value :new.categoria_id,
                       'preco' value :new.preco, 'custo' value :new.custo, 'taxa_iva' value :new.taxa_iva,
                       'stock_atual' value :new.stock_atual, 'stock_minimo' value :new.stock_minimo,
                       'ativo' value :new.ativo)
      into l_depois from dual;
  end if;
  pkg_auditoria.registrar(
    'ERP_PRODUTOS',
    coalesce(:new.produto_id, :old.produto_id),
    case when inserting then 'INSERT' when updating then 'UPDATE' else 'DELETE' end,
    l_antes,
    l_depois
  );
end;
/

-- Totals change on every line edit of a draft; only status and numbering
-- changes matter for the audit trail, so the trigger fires on those columns.
create or replace trigger erp_faturas_aud
after insert or delete or update of status, numero, data_emissao, data_pagamento, cliente_id, vendedor_id
on erp_faturas
for each row
declare
  l_antes  clob;
  l_depois clob;
begin
  if updating or deleting then
    select json_object('numero' value :old.numero, 'status' value :old.status, 'cliente_id' value :old.cliente_id,
                       'vendedor_id' value :old.vendedor_id, 'total' value :old.total,
                       'data_emissao' value :old.data_emissao, 'data_pagamento' value :old.data_pagamento)
      into l_antes from dual;
  end if;
  if inserting or updating then
    select json_object('numero' value :new.numero, 'status' value :new.status, 'cliente_id' value :new.cliente_id,
                       'vendedor_id' value :new.vendedor_id, 'total' value :new.total,
                       'data_emissao' value :new.data_emissao, 'data_pagamento' value :new.data_pagamento)
      into l_depois from dual;
  end if;
  pkg_auditoria.registrar(
    'ERP_FATURAS',
    coalesce(:new.fatura_id, :old.fatura_id),
    case when inserting then 'INSERT' when updating then 'UPDATE' else 'DELETE' end,
    l_antes,
    l_depois
  );
end;
/

-- The audit log is append-only: nobody, not even the app, rewrites history.
create or replace trigger erp_auditoria_imutavel
before update or delete on erp_auditoria
begin
  raise_application_error(-20030, 'O registo de auditoria não pode ser alterado nem apagado.');
end;
/

-- Same rule for the stock ledger: corrections are new movements, never edits.
create or replace trigger erp_mov_estoque_imutavel
before update or delete on erp_mov_estoque
begin
  raise_application_error(-20031, 'Movimentos de stock não podem ser alterados nem apagados.');
end;
/
