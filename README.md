**English** · [Português](README.pt-BR.md)

# Enterprise ERP · Oracle APEX

[![CI](https://github.com/dropeo/enterprise-erp-apex/actions/workflows/ci.yml/badge.svg)](https://github.com/dropeo/enterprise-erp-apex/actions/workflows/ci.yml)
![Oracle APEX](https://img.shields.io/badge/Oracle%20APEX-26.2-F80000?logo=oracle&logoColor=white)
![Oracle Database](https://img.shields.io/badge/Oracle%20Database-23ai-F80000?logo=oracle&logoColor=white)
![PL/SQL](https://img.shields.io/badge/PL%2FSQL-packages%20%26%20triggers-336791)
![Docker](https://img.shields.io/badge/Docker-tests-2496ED?logo=docker&logoColor=white)
![License: MIT](https://img.shields.io/badge/license-MIT-green)

A small-business ERP built on Oracle APEX: customers, employees, inventory,
simulated invoicing with Portuguese VAT, reports, a KPI dashboard, role-based
permissions and a full audit trail.

The business rules live in the database as PL/SQL packages, so every client
(the APEX app, an ORDS REST call, a script) gets the same validation. A
36-test suite runs on every push against a real Oracle Database in GitHub Actions.

## Live demo

**[Open the app on Oracle APEX](https://oracleapex.com/ords/r/dropedev/enterprise-erp)**, no install needed.

| User | Password | Role |
| --- | --- | --- |
| `ADMIN_DEMO` | `Demo@2026` | Administrator |
| `GERENTE_DEMO` | `Demo@2026` | Manager |
| `VENDEDOR_DEMO` | `Demo@2026` | Salesperson |

These are public demo accounts on fictitious data, created by the seed script.
The password is stored only as a salted SHA-256 hash, and no real credential is
used anywhere. Please do not enter real personal data.

![Dashboard](docs/img/dashboard.jpg)

| Issued and paid invoice | Sign-in with the demo accounts |
| --- | --- |
| ![Invoice](docs/img/fatura.jpg) | ![Login](docs/img/login.png) |

### What each role can do

| | ADMIN | GERENTE | VENDEDOR |
| --- | :-: | :-: | :-: |
| Dashboard, customers, products, invoices | ✓ | ✓ | ✓ |
| Issue an invoice and mark it paid | ✓ | ✓ | ✓ |
| Cancel an invoice, delete a customer | ✓ | ✓ | |
| Edit products, stock movements, employees | ✓ | ✓ | |
| Audit log | ✓ | | |

Stock is never edited by hand: it only changes through stock movements and when invoices are issued or cancelled.

## Architecture

```mermaid
flowchart LR
  user([User: ADMIN / GERENTE / VENDEDOR])

  subgraph APEX["Oracle APEX app"]
    pages[Pages: dashboard, customers,<br/>employees, stock, invoices, reports]
    authz[Authorization schemes<br/>per page and per action]
  end

  subgraph DB["Oracle Database"]
    pkg_fat[pkg_faturacao]
    pkg_est[pkg_estoque]
    pkg_aud[pkg_auditoria]
    tables[(ERP_* tables)]
    views[[Reporting views<br/>ERP_V_*]]
    trg{{Audit triggers}}
  end

  user --> pages
  pages --> authz
  pages -- calls --> pkg_fat
  pkg_fat -- issue / cancel --> pkg_est
  pkg_fat --> tables
  pkg_est --> tables
  tables -- every change --> trg --> pkg_aud --> tables
  pages -- reads --> views --> tables
```

## Features

| Module | What it does |
| --- | --- |
| **Customers** | Register, search (case-insensitive index) and purchase history per customer. NIF validated by CHECK constraint. |
| **Employees** | Employees, positions and departments, optionally linked to an app login. |
| **Inventory** | Products and categories, an append-only stock ledger (in/out), and a low-stock alert. Stock can never go negative. |
| **Invoicing** | Draft (works as the order), issue, pay, cancel. Gap-free sequential numbering per year (`FT 2026/000123`), VAT 23 / 13 / 6 / 0 %, line prices frozen at sale time. Issuing takes stock out automatically, all or nothing. Cancelling returns it. |
| **Reports** | Sales by period, best-selling products, top customers, stock value, revenue vs. expenses. |
| **Dashboard** | KPI cards per module with month-over-month trend, sales chart, top products, employee summary. |
| **Permissions** | ADMIN, GERENTE and VENDEDOR roles, checked per page and per action. |
| **Audit** | Triggers record who changed what and when, with before/after JSON. The log cannot be edited or deleted. |

### Business rules worth a look

- **Gap-free numbering.** Oracle sequences lose numbers on rollback, which invoice law does not allow. Numbers come from a per-year row that is locked while issuing ([02_packages.sql](database/02_packages.sql)).
- **Atomic issue.** If one product lacks stock, nothing changes: no stock movement, no number used. A savepoint protects callers that catch the error and carry on.
- **No overselling.** Each stock change locks the product row (`SELECT … FOR UPDATE`), and lines are locked in a fixed order to avoid deadlocks.
- **Chronological numbering.** An invoice cannot be issued with a date earlier than the last one of the year.
- **Immutable history.** The audit log and the stock ledger reject `UPDATE` and `DELETE`; corrections are new rows.

## Tech stack

- **Oracle APEX 26.2** on apex.oracle.com (low-code UI, authorization schemes)
- **Oracle Database 23ai**: SQL, PL/SQL packages, triggers, views, JSON
- **Docker** + **Oracle Database Free** (`gvenzl/oracle-free`) for local and CI tests
- **GitHub Actions**: EditorConfig checker, ShellCheck, full database test cycle

## Getting started

### 1. Install on Oracle APEX

Step-by-step guide: [docs/INSTALACAO.md](docs/INSTALACAO.md) (Portuguese).

1. In your APEX workspace, open **SQL Workshop → SQL Scripts → Upload**.
2. Upload and run, in order: `01_tables.sql`, `02_packages.sql`, `03_triggers.sql`, `04_views.sql`, `06_dashboard.sql`, `07_fatura_ui.sql`, `05_seed.sql`.
3. Import the app: **App Builder → Import**, file `apex/f58143.sql`.
4. The user who runs the seed becomes `ADMIN`; the demo accounts sign in with `Demo@2026`.

To remove everything, run `database/99_uninstall.sql`.

### 2. Run the tests locally (Docker)

```bash
cp .env.example .env          # then set your own passwords
docker compose up -d --wait   # Oracle Database Free, first start takes a few minutes
./scripts/test.sh             # install -> tests -> seed -> checks -> uninstall
docker compose down
```

Expected output ends with `36/36 testes passaram.`, the integrity checks all `ok`, and `== tudo certo`.

## Project structure

```text
enterprise-erp-apex/
├── apex/
│   └── f58143.sql          # APEX application export
├── database/
│   ├── 01_tables.sql       # tables, PK/FK/CHECK, indexes, COMMENT ON
│   ├── 02_packages.sql     # pkg_auditoria, pkg_estoque, pkg_faturacao, pkg_seguranca
│   ├── 03_triggers.sql     # audit triggers, immutable ledger and log
│   ├── 04_views.sql        # reporting and dashboard views
│   ├── 05_seed.sql         # 6 months of fictitious demo data
│   ├── 06_dashboard.sql    # pkg_dashboard: home dashboard as HTML + SVG
│   ├── 07_fatura_ui.sql    # pkg_fatura_ui: actions and view of the invoice page
│   └── 99_uninstall.sql    # clean, re-runnable removal
├── tests/
│   ├── test_regras_negocio.sql  # 36 unit tests with assertions
│   ├── verificar_seed.sql       # integrity checks over the demo data
│   └── instalar.sql, seed.sql, desinstalar.sql  # wrappers used by the runner
├── scripts/test.sh         # full database cycle against the container
├── docs/                   # decisions, demo script, install guide (PT)
├── docker-compose.yml      # local Oracle Database Free
└── .github/workflows/ci.yml
```

## Tests

| Suite | What it covers |
| --- | --- |
| `test_regras_negocio.sql` | 36 tests: stock in/out, negative stock refused, invalid quantities, low-stock alert, VAT rounding, totals, merged lines, frozen prices, sequential and per-year numbering, out-of-order dates refused, atomic issue on missing stock, payment and cancellation rules, draft deletion, audit content and immutability, sign-in and roles, dashboard rendering and HTML escaping, invoice page actions and error messages. |
| `verificar_seed.sql` | 10 invariants over the demo data: stock equals the ledger sum, no gaps in numbering, numbers follow dates, totals match lines, every issued invoice has stock movements. |

Each test runs inside a savepoint and is rolled back, so tests never depend on
each other or on the seed. utPLSQL was not used because it cannot be installed on
apex.oracle.com. The reasoning is in [docs/DECISOES.md](docs/DECISOES.md).

## Security

- **Authorization by role** on every page and action (ADMIN, GERENTE, VENDEDOR).
- **No string-built SQL.** Packages use static SQL and bind variables. The only dynamic DDL (uninstall) uses a fixed list checked with `DBMS_ASSERT`, and the dashboard link calls `apex_page.get_url` dynamically with binds.
- **Validation in the database**: CHECK constraints plus package checks, with clear messages (`ORA-200xx` codes in the API, plain text in the app) and no stack traces shown to users.
- **Secrets** only in `.env` (git-ignored). CI generates throwaway passwords per run.
- **Pinned versions**: Docker images by tag, GitHub Actions by commit SHA, read-only workflow permissions.
- **Audit trail** that cannot be modified, even by the app.

## Roadmap

- [x] Schema, packages, triggers, views, seed and uninstall
- [x] PL/SQL test suite and CI with a real Oracle Database
- [x] APEX application: dashboard, invoice page, role-based authorization, export in `apex/`
- [x] Screenshots and a 5-minute demo script ([docs/DEMO.md](docs/DEMO.md))
- [ ] Demo GIF
- [ ] Nightly reset of the public demo data
- [ ] Optional React front end over ORDS REST APIs

## License

MIT. See [LICENSE](LICENSE).

## Author

**João Pedro de Oliveira** · Full-Stack Developer · Porto, Portugal
[Portfolio](https://dropedev.vercel.app) · [LinkedIn](https://www.linkedin.com/in/dropedev) · [GitHub](https://github.com/dropeo)
