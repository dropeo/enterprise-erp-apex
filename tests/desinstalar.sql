-- Runs the uninstall and checks that no ERP object is left behind.
whenever sqlerror exit failure rollback
whenever oserror exit failure
set serveroutput on
set feedback off
@/opt/erp/database/99_uninstall.sql

declare
  l_restantes number;
begin
  select count(*) into l_restantes
    from user_objects
   where object_name like 'ERP\_%' escape '\' or object_name like 'PKG\_%' escape '\';
  if l_restantes > 0 then
    raise_application_error(-20996, l_restantes || ' objeto(s) não foram removidos.');
  end if;
  dbms_output.put_line('Esquema limpo.');
end;
/
