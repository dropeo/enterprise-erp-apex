# Progresso — Enterprise ERP (Oracle APEX)

## Feito
- **2026-12-14** Repositório criado (`.gitignore`, `.env.example`, `.editorconfig`, `LICENSE` MIT).
- **2026-12-14** Scripts SQL em `database/` (01 a 05 e 99):
  - 13 tabelas e 12 views.
  - Os packages `pkg_auditoria`, `pkg_estoque` e `pkg_faturacao`.
  - Triggers de auditoria.
  - Seed e uninstall.
- **2026-12-14** Banco Oracle 23 Free local em Docker (`docker-compose.yml`) e o runner `scripts/test.sh`, que faz instalar → testes → seed → verificações → desinstalar.
- **2026-12-14** Testes em `tests/`:
  - `test_regras_negocio.sql`: 24 testes unitários de estoque, faturação e auditoria. **24/24 a passar.**
  - `verificar_seed.sql`: 8 verificações de integridade sobre os dados de demo. **8/8 a passar.**
  - O seed gera 40 clientes, 29 produtos, 308 faturas, 871 movimentos e 1796 registos de auditoria.
  - O uninstall deixa o esquema limpo e pode ser rodado de novo.
- **2026-12-14** Regra nova, encontrada pelas verificações: a data de emissão não pode ser anterior à da última fatura do ano (numeração cronológica, erro -20022).

## Onde parou
O banco está completo e testado localmente. Nada foi commitado ainda.

## Próximo passo
1. Commits incrementais (Conventional Commits).
2. GitHub Actions: lint e o mesmo `scripts/test.sh` com o Oracle como service container.
3. Construir o app no apex.oracle.com (workspace `dropedev`). O login é feito pelo utilizador.
