#!/usr/bin/env bash
# Full database check against the local Oracle container:
# install -> unit tests -> seed -> integrity checks -> uninstall.
# Usage: docker compose up -d --wait && ./scripts/test.sh
set -euo pipefail

cd "$(dirname "$0")/.."
# Git Bash on Windows would rewrite the container paths below.
export MSYS_NO_PATHCONV=1

if [[ -f .env ]]; then
  set -a
  # shellcheck source=/dev/null
  source .env
  set +a
fi
: "${APP_USER:=erp}"
: "${APP_USER_PASSWORD:?set APP_USER_PASSWORD in .env}"

# The password goes through stdin, never on the command line, so it does
# not show up in the process list.
sql() {
  echo "== $1"
  { echo "connect ${APP_USER}/${APP_USER_PASSWORD}@//localhost/FREEPDB1"; echo "@/opt/erp/tests/$1"; echo "exit"; } \
    | docker compose exec -T oracle sqlplus -s -l /nolog
}

# Start from a clean schema even if a previous run stopped halfway.
sql desinstalar.sql >/dev/null || true

sql instalar.sql
sql test_regras_negocio.sql
sql seed.sql
sql verificar_seed.sql
sql desinstalar.sql
echo "== tudo certo"
