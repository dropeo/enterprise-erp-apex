-- Container paths: these wrappers run inside the local Oracle container (scripts/test.sh).
-- Installs the schema objects (01-04) and fails on any error, including
-- PL/SQL compiled with errors, which SQL*Plus only reports as a warning.
whenever sqlerror exit failure rollback
whenever oserror exit failure
set define off
set feedback off

@/opt/erp/database/01_tables.sql
@/opt/erp/database/02_packages.sql
@/opt/erp/database/03_triggers.sql
@/opt/erp/database/04_views.sql
@/opt/erp/database/06_dashboard.sql
@/opt/erp/database/07_fatura_ui.sql

set serveroutput on
declare
  l_erros number;
begin
  for e in (select name, type, line, text from user_errors order by name, sequence) loop
    dbms_output.put_line(e.type || ' ' || e.name || ' linha ' || e.line || ': ' || e.text);
  end loop;
  select count(*) into l_erros from user_errors;
  if l_erros > 0 then
    raise_application_error(-20997, l_erros || ' erro(s) de compilação.');
  end if;
end;
/
