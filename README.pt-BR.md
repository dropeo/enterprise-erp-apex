[English](README.md) · **Português**

# Enterprise ERP · Oracle APEX

[![CI](https://github.com/dropeo/enterprise-erp-apex/actions/workflows/ci.yml/badge.svg)](https://github.com/dropeo/enterprise-erp-apex/actions/workflows/ci.yml)
![Oracle APEX](https://img.shields.io/badge/Oracle%20APEX-26.2-F80000?logo=oracle&logoColor=white)
![Oracle Database](https://img.shields.io/badge/Oracle%20Database-23ai-F80000?logo=oracle&logoColor=white)
![PL/SQL](https://img.shields.io/badge/PL%2FSQL-packages%20%26%20triggers-336791)
![Docker](https://img.shields.io/badge/Docker-testes-2496ED?logo=docker&logoColor=white)
![Licença: MIT](https://img.shields.io/badge/licen%C3%A7a-MIT-green)

ERP para pequenas empresas feito em Oracle APEX: clientes, funcionários,
estoque, faturação simulada com IVA português, relatórios, dashboard de KPIs,
permissões por perfil e auditoria completa.

As regras de negócio ficam no banco, em packages PL/SQL, para que qualquer
cliente (o app APEX, uma chamada REST via ORDS, um script) passe pela mesma
validação. Uma suíte de 36 testes roda a cada push num Oracle Database real no
GitHub Actions.

## Demo ao vivo

**[Abrir o app no Oracle APEX](https://oracleapex.com/ords/r/dropedev/enterprise-erp)**, sem instalar nada.

| Usuário | Senha | Perfil |
| --- | --- | --- |
| `ADMIN_DEMO` | `Demo@2026` | Administrador |
| `GERENTE_DEMO` | `Demo@2026` | Gerente |
| `VENDEDOR_DEMO` | `Demo@2026` | Vendedor |

São contas públicas de demonstração, com dados fictícios, criadas pelo script de
seed. A senha fica guardada só como hash SHA-256 com salt, e nenhuma credencial
real é usada. Por favor, não insira dados pessoais reais.

![Dashboard](docs/img/dashboard.jpg)

| Fatura emitida e paga | Login com as contas de demonstração |
| --- | --- |
| ![Fatura](docs/img/fatura.jpg) | ![Login](docs/img/login.png) |

### O que cada perfil pode fazer

| | ADMIN | GERENTE | VENDEDOR |
| --- | :-: | :-: | :-: |
| Dashboard, clientes, produtos, faturas | ✓ | ✓ | ✓ |
| Emitir e marcar fatura como paga | ✓ | ✓ | ✓ |
| Cancelar fatura, excluir cliente | ✓ | ✓ | |
| Editar produtos, movimentos de estoque, funcionários | ✓ | ✓ | |
| Auditoria | ✓ | | |

O estoque nunca é editado à mão: só muda por movimentos e pela emissão ou cancelamento de faturas.

## Arquitetura

```mermaid
flowchart LR
  user([Usuário: ADMIN / GERENTE / VENDEDOR])

  subgraph APEX["App Oracle APEX"]
    pages[Páginas: dashboard, clientes,<br/>funcionários, estoque, faturas, relatórios]
    authz[Esquemas de autorização<br/>por página e por ação]
  end

  subgraph DB["Oracle Database"]
    pkg_fat[pkg_faturacao]
    pkg_est[pkg_estoque]
    pkg_aud[pkg_auditoria]
    tables[(Tabelas ERP_*)]
    views[[Views de relatório<br/>ERP_V_*]]
    trg{{Triggers de auditoria}}
  end

  user --> pages
  pages --> authz
  pages -- chama --> pkg_fat
  pkg_fat -- emitir / cancelar --> pkg_est
  pkg_fat --> tables
  pkg_est --> tables
  tables -- cada alteração --> trg --> pkg_aud --> tables
  pages -- lê --> views --> tables
```

## Funcionalidades

| Módulo | O que faz |
| --- | --- |
| **Clientes** | Cadastro, busca (índice sem diferenciar maiúsculas) e histórico de compras por cliente. NIF validado por CHECK constraint. |
| **Funcionários** | Funcionários, cargos e departamentos, com ligação opcional a um login do app. |
| **Estoque** | Produtos e categorias, livro de movimentos só de inserção (entrada/saída) e alerta de estoque mínimo. O estoque nunca fica negativo. |
| **Faturação** | Rascunho (funciona como pedido), emissão, pagamento e cancelamento. Numeração sequencial sem falhas por ano (`FT 2026/000123`), IVA 23 / 13 / 6 / 0 %, preço congelado na linha. Emitir baixa o estoque automaticamente, tudo ou nada. Cancelar devolve. |
| **Relatórios** | Vendas por período, produtos mais vendidos, clientes que mais compram, valor em estoque, receitas vs. despesas. |
| **Dashboard** | Cartões de KPIs por módulo com tendência mês a mês, gráfico de vendas, top produtos e resumo de funcionários. |
| **Permissões** | Perfis ADMIN, GERENTE e VENDEDOR, verificados por página e por ação. |
| **Auditoria** | Triggers registram quem alterou o quê e quando, com o antes e o depois em JSON. O log não pode ser editado nem apagado. |

### Regras de negócio que valem a pena ver

- **Numeração sem falhas.** Sequences do Oracle perdem números em rollback, o que a lei de faturação não permite. O número vem de uma linha por ano, bloqueada durante a emissão ([02_packages.sql](database/02_packages.sql)).
- **Emissão atômica.** Se um produto não tem estoque, nada muda: nenhum movimento, nenhum número consumido. Um savepoint protege quem captura o erro e continua.
- **Sem vender o que não há.** Cada alteração de estoque bloqueia a linha do produto (`SELECT … FOR UPDATE`), e as linhas são bloqueadas sempre na mesma ordem para evitar deadlocks.
- **Numeração cronológica.** Uma fatura não pode ser emitida com data anterior à última do ano.
- **Histórico imutável.** A auditoria e o livro de estoque recusam `UPDATE` e `DELETE`; correções são novas linhas.

## Stack

- **Oracle APEX 26.2** no apex.oracle.com (interface low-code, esquemas de autorização)
- **Oracle Database 23ai**: SQL, packages PL/SQL, triggers, views, JSON
- **Docker** + **Oracle Database Free** (`gvenzl/oracle-free`) para testes locais e no CI
- **GitHub Actions**: EditorConfig checker, ShellCheck, ciclo completo de testes do banco

## Como rodar

### 1. Instalar no Oracle APEX

Passo a passo completo: [docs/INSTALACAO.md](docs/INSTALACAO.md).

1. No seu workspace APEX, abra **SQL Workshop → SQL Scripts → Upload**.
2. Envie e execute, nesta ordem: `01_tables.sql`, `02_packages.sql`, `03_triggers.sql`, `04_views.sql`, `06_dashboard.sql`, `07_fatura_ui.sql`, `05_seed.sql`.
3. Importe o app: **App Builder → Import**, arquivo `apex/f58143.sql`.
4. O usuário que executa o seed vira `ADMIN`; as contas de demo entram com `Demo@2026`.

Para remover tudo, execute `database/99_uninstall.sql`.

### 2. Rodar os testes localmente (Docker)

```bash
cp .env.example .env          # depois defina suas próprias senhas
docker compose up -d --wait   # Oracle Database Free; o primeiro arranque leva alguns minutos
./scripts/test.sh             # instalar -> testes -> seed -> verificações -> desinstalar
docker compose down
```

A saída esperada termina com `36/36 testes passaram.`, todas as verificações `ok` e `== tudo certo`.

## Estrutura de pastas

```text
enterprise-erp-apex/
├── apex/
│   └── f58143.sql          # export da aplicação APEX
├── database/
│   ├── 01_tables.sql       # tabelas, PK/FK/CHECK, índices, COMMENT ON
│   ├── 02_packages.sql     # pkg_auditoria, pkg_estoque, pkg_faturacao, pkg_seguranca
│   ├── 03_triggers.sql     # auditoria, livro de estoque e log imutáveis
│   ├── 04_views.sql        # views de relatório e do dashboard
│   ├── 05_seed.sql         # 6 meses de dados fictícios
│   ├── 06_dashboard.sql    # pkg_dashboard: dashboard em HTML + SVG
│   ├── 07_fatura_ui.sql    # pkg_fatura_ui: ações e visualização da página de fatura
│   └── 99_uninstall.sql    # remoção limpa, pode ser executada de novo
├── tests/
│   ├── test_regras_negocio.sql  # 36 testes unitários com asserções
│   ├── verificar_seed.sql       # verificações de integridade dos dados de demo
│   └── instalar.sql, seed.sql, desinstalar.sql  # usados pelo runner
├── scripts/test.sh         # ciclo completo do banco no container
├── docs/                   # decisões, roteiro de demo, instalação
├── docker-compose.yml      # Oracle Database Free local
└── .github/workflows/ci.yml
```

## Testes

| Suíte | O que cobre |
| --- | --- |
| `test_regras_negocio.sql` | 36 testes: entrada/saída de estoque, estoque negativo recusado, quantidades inválidas, alerta de mínimo, arredondamento do IVA, totais, linhas somadas, preço congelado, numeração sequencial e por ano, datas fora de ordem recusadas, emissão atômica sem estoque, regras de pagamento e cancelamento, exclusão de rascunho, conteúdo e imutabilidade da auditoria, login e perfis, dashboard e escape de HTML, ações da tela de fatura e mensagens de erro. |
| `verificar_seed.sql` | 10 invariantes nos dados de demo: estoque igual à soma dos movimentos, numeração sem falhas, números seguem as datas, totais batem com as linhas, toda fatura emitida tem movimentos de estoque. |

Cada teste roda dentro de um savepoint e é desfeito, então os testes não
dependem uns dos outros nem do seed. O utPLSQL não foi usado porque não pode ser
instalado no apex.oracle.com. O raciocínio está em [docs/DECISOES.md](docs/DECISOES.md).

## Segurança

- **Autorização por perfil** em cada página e ação (ADMIN, GERENTE, VENDEDOR).
- **Sem SQL montado com texto.** Os packages usam SQL estático e bind variables. O único DDL dinâmico (uninstall) usa uma lista fixa verificada com `DBMS_ASSERT`, e o link do dashboard chama `apex_page.get_url` de forma dinâmica com binds.
- **Validação no banco**: CHECK constraints e verificações nos packages, com mensagens claras (códigos `ORA-200xx` na API, texto simples no app) e sem stack trace para o usuário.
- **Segredos** só no `.env` (ignorado pelo git). O CI gera senhas descartáveis a cada execução.
- **Versões fixas**: imagens Docker por tag, GitHub Actions por SHA de commit, workflow só com permissão de leitura.
- **Auditoria** que não pode ser alterada, nem pelo próprio app.

## Próximos passos

- [x] Esquema, packages, triggers, views, seed e uninstall
- [x] Suíte de testes PL/SQL e CI com Oracle Database real
- [x] App APEX: dashboard, tela de fatura, autorização por perfil, export em `apex/`
- [x] Screenshots e roteiro de demo de 5 minutos ([docs/DEMO.md](docs/DEMO.md))
- [ ] GIF da demo
- [ ] Reset diário dos dados da demo pública
- [ ] Front-end React opcional sobre APIs REST do ORDS

## Licença

MIT. Veja [LICENSE](LICENSE).

## Autor

**João Pedro de Oliveira** · Desenvolvedor Full-Stack · Porto, Portugal
[Portfólio](https://dropedev.vercel.app) · [LinkedIn](https://www.linkedin.com/in/dropedev) · [GitHub](https://github.com/dropeo)
