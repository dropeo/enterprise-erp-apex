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

if [[ -z "$(docker compose ps --status running --quiet oracle)" ]]; then
  echo "Oracle container is not running. Start it with: docker compose up -d --wait" >&2
  exit 1
fi

# The password goes through stdin, never on the command line, so it does
# not show up in the process list.
sql() {
  echo "== $1"
  local out
  out=$({ echo "connect ${APP_USER}/${APP_USER_PASSWORD}@//localhost/FREEPDB1"; echo "@/opt/erp/tests/$1"; echo "exit"; } \
    | docker compose exec -T oracle sqlplus -s -l /nolog) || { echo "$out"; return 1; }
  echo "$out"
  # SQL*Plus client errors (SP2-) do not change the exit code, so a script
  # that never ran would otherwise look green.
  if grep -q 'SP2-' <<<"$out"; then
    echo "SQL*Plus error in $1" >&2
    return 1
  fi
}

# Start from a clean schema even if a previous run stopped halfway.
sql desinstalar.sql >/dev/null || true

sql instalar.sql
sql test_regras_negocio.sql
sql seed.sql
sql verificar_seed.sql
sql desinstalar.sql
echo "== tudo certo"
