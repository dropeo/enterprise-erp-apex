-- Container paths: these wrappers run inside the local Oracle container (scripts/test.sh).
whenever sqlerror exit failure rollback
whenever oserror exit failure
set define off
set feedback off
@/opt/erp/database/05_seed.sql
