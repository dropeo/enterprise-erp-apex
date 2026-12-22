# Roteiro de demo (5 minutos)

App: https://oracleapex.com/ords/r/dropedev/enterprise-erp · senha das contas: `Demo@2026`

## 0:00 · Contexto (30 s)

"ERP para uma pequena empresa, feito em Oracle APEX. As regras de negócio estão
no banco, em packages PL/SQL, com 36 testes rodando no GitHub Actions contra um
Oracle real."

## 0:30 · Dashboard (1 min) · `ADMIN_DEMO`

- Cartões dos módulos e KPIs do mês com tendência.
- Ponto a mostrar: a comparação é com **os mesmos dias** do mês anterior, e o
  mês em curso aparece tracejado no gráfico, para não sugerir uma queda falsa.
- Tudo é desenhado por `pkg_dashboard` (HTML + SVG), versionado e testado,
  incluindo o escape de HTML.

## 1:30 · Emitir uma fatura (1 min 30 s)

1. **Faturas → Nova fatura**: cliente e vendedor, **Criar rascunho**.
2. Clique em **Emitir** sem itens: aparece a mensagem de regra, sem erro técnico.
3. Adicione dois produtos e mostre o IVA por linha e os totais.
4. **Emitir**: a fatura recebe o próximo número da série (`FT 2026/000NNN`) e o
   estoque sai, tudo ou nada (savepoint).
5. **Marcar como paga**.

## 3:00 · Perfis (1 min)

- Saia e entre como `VENDEDOR_DEMO`: o menu não mostra Funcionários,
  Movimentos nem Auditoria, e o botão **Cancelar fatura** não aparece.
- Entre como `GERENTE_DEMO`: pode cancelar, mas não vê a Auditoria.
- As permissões usam `pkg_seguranca.tem_perfil`, por página, botão e item de menu.

## 4:00 · Auditoria e código (1 min) · `ADMIN_DEMO`

- **Auditoria**: quem mudou o quê, com o antes e o depois em JSON. A tabela é
  imutável (trigger), nem o app consegue apagar.
- No GitHub: `database/02_packages.sql` (numeração sem buracos com `SELECT ...
  FOR UPDATE`), `tests/test_regras_negocio.sql` e o workflow de CI.

## Perguntas prováveis

- **Por que regras no banco?** Qualquer cliente (APEX, REST, script) passa pelas
  mesmas validações.
- **E a senha?** SHA-256 com salt por usuário e 1000 iterações; o `DBMS_CRYPTO`
  não existe no apex.oracle.com (ver `docs/DECISOES.md`).
