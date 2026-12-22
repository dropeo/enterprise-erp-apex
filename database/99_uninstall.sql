--------------------------------------------------------------------------------
-- Enterprise ERP (Oracle APEX)
-- 99_uninstall.sql: removes every database object created by scripts 01-07.
--
-- Objects are listed by name instead of dropping "everything ERP_%", so the
-- script can never remove something it did not create. Missing objects are
-- skipped, so it is safe to run more than once.
-- The APEX application itself is removed in App Builder.
--------------------------------------------------------------------------------
declare
  type t_objeto is record (tipo varchar2(30), nome varchar2(128));
  type t_lista  is table of t_objeto;

  l_objetos t_lista := t_lista(
    t_objeto('VIEW',    'ERP_V_KPIS'),
    t_objeto('VIEW',    'ERP_V_RESUMO_FUNCIONARIOS'),
    t_objeto('VIEW',    'ERP_V_ALERTA_ESTOQUE'),
    t_objeto('VIEW',    'ERP_V_VALOR_ESTOQUE'),
    t_objeto('VIEW',    'ERP_V_HISTORICO_CLIENTE'),
    t_objeto('VIEW',    'ERP_V_TOP_CLIENTES'),
    t_objeto('VIEW',    'ERP_V_VENDAS_CATEGORIA'),
    t_objeto('VIEW',    'ERP_V_PRODUTOS_MAIS_VENDIDOS'),
    t_objeto('VIEW',    'ERP_V_RECEITAS_DESPESAS'),
    t_objeto('VIEW',    'ERP_V_DESPESAS_MENSAIS'),
    t_objeto('VIEW',    'ERP_V_VENDAS_MENSAIS'),
    t_objeto('VIEW',    'ERP_V_VENDAS_ITENS'),
    t_objeto('PACKAGE', 'PKG_FATURA_UI'),
    t_objeto('PACKAGE', 'PKG_DASHBOARD'),
    t_objeto('PACKAGE', 'PKG_SEGURANCA'),
    t_objeto('PACKAGE', 'PKG_FATURACAO'),
    t_objeto('PACKAGE', 'PKG_ESTOQUE'),
    t_objeto('PACKAGE', 'PKG_AUDITORIA'),
    -- Children before parents; triggers and indexes go with their tables.
    t_objeto('TABLE',   'ERP_MOV_ESTOQUE'),
    t_objeto('TABLE',   'ERP_FATURA_ITENS'),
    t_objeto('TABLE',   'ERP_FATURAS'),
    t_objeto('TABLE',   'ERP_SERIES_FATURA'),
    t_objeto('TABLE',   'ERP_PRODUTOS'),
    t_objeto('TABLE',   'ERP_CATEGORIAS'),
    t_objeto('TABLE',   'ERP_CLIENTES'),
    t_objeto('TABLE',   'ERP_FUNCIONARIOS'),
    t_objeto('TABLE',   'ERP_CARGOS'),
    t_objeto('TABLE',   'ERP_DEPARTAMENTOS'),
    t_objeto('TABLE',   'ERP_USUARIOS'),
    t_objeto('TABLE',   'ERP_DESPESAS'),
    t_objeto('TABLE',   'ERP_AUDITORIA')
  );

  e_nao_existe exception;
  pragma exception_init(e_nao_existe, -942);    -- table or view does not exist
  e_pkg_nao_existe exception;
  pragma exception_init(e_pkg_nao_existe, -4043); -- object does not exist
begin
  for i in 1 .. l_objetos.count loop
    begin
      -- Names come from the fixed list above, never from user input;
      -- DBMS_ASSERT still guards the dynamic DDL.
      execute immediate 'drop ' || l_objetos(i).tipo || ' '
        || dbms_assert.simple_sql_name(l_objetos(i).nome)
        || case l_objetos(i).tipo when 'TABLE' then ' cascade constraints purge' end;
      dbms_output.put_line('Removido: ' || l_objetos(i).tipo || ' ' || l_objetos(i).nome);
    exception
      when e_nao_existe or e_pkg_nao_existe then
        dbms_output.put_line('Já não existia: ' || l_objetos(i).tipo || ' ' || l_objetos(i).nome);
    end;
  end loop;
end;
/
