# Instalação no Oracle APEX

Guia passo a passo para instalar o Enterprise ERP num workspace do Oracle APEX
(por exemplo, a conta gratuita do [apex.oracle.com](https://apex.oracle.com)).

## Pré-requisitos

- Um workspace Oracle APEX (testado no APEX 26.2 com Oracle Database 23ai).
- Os ficheiros da pasta `database/` deste repositório.

## 1. Criar os objetos do banco

1. Entre no workspace e abra **SQL Workshop → SQL Scripts**.
2. Clique em **Upload**, escolha `database/01_tables.sql` e confirme.
3. Na lista de scripts, clique em **Run** ao lado do script e depois em **Run Now**.
4. Repita para os outros scripts, **nesta ordem**:

   | Ordem | Script | O que cria |
   | --- | --- | --- |
   | 1 | `01_tables.sql` | 13 tabelas, constraints, índices e comentários |
   | 2 | `02_packages.sql` | `pkg_auditoria`, `pkg_estoque`, `pkg_faturacao`, `pkg_seguranca` |
   | 3 | `03_triggers.sql` | triggers de auditoria e de imutabilidade |
   | 4 | `04_views.sql` | 12 views de relatório e do dashboard |
   | 5 | `06_dashboard.sql` | `pkg_dashboard`, que desenha o dashboard |
   | 6 | `07_fatura_ui.sql` | `pkg_fatura_ui`, usado pela página de fatura |
   | 7 | `05_seed.sql` | dados de demonstração (cerca de 6 meses de vendas) |

5. Depois de cada execução, confira o resumo: a coluna **Errors** tem de estar a `0`.

> O seed gera as vendas relativas à data de instalação: o dashboard mostra
> sempre os últimos 6 meses. O usuário que executa o seed fica com o perfil `ADMIN`.

## 2. Conferir a instalação

Em **SQL Workshop → SQL Commands**, execute:

```sql
select object_type, count(*) from user_objects
 where object_name like 'ERP\_%' escape '\' or object_name like 'PKG\_%' escape '\'
 group by object_type;

select * from erp_v_kpis;
```

O primeiro comando deve listar tabelas, views, packages e triggers sem objetos
`INVALID`. O segundo devolve uma linha com os KPIs do dashboard.

## 3. Rodar os testes no próprio workspace (opcional)

Faça upload e execute `tests/test_regras_negocio.sql` como um script normal. O
resultado termina com `36/36 testes passaram.`. Cada teste é desfeito no fim,
então os dados do seed não são alterados.

## 4. Importar a aplicação APEX

1. Abra **App Builder → Import**.
2. Escolha o arquivo `apex/f58143.sql`, tipo **Application, Page or Component Export**.
3. Siga o assistente e, no fim, clique em **Install Application**. Se o ID 58143
   já existir no seu workspace, escolha **Auto Assign New Application ID**.
4. Abra o app: a autenticação é **ERP Users** (`pkg_seguranca.autenticar`), já
   marcada como atual no export.

![Login com as contas de demonstração](img/login.png)

## 5. Entrar com os usuários de demonstração

O seed cria `ADMIN_DEMO`, `GERENTE_DEMO` e `VENDEDOR_DEMO`, todos com a senha
`Demo@2026` (guardada só como hash). Para trocar uma senha:

```sql
begin
  pkg_seguranca.definir_senha('ADMIN_DEMO', 'nova-senha-forte');
  commit;
end;
/
```

![Dashboard](img/dashboard.jpg)

## Desinstalar

1. Em **App Builder**, apague a aplicação.
2. Em **SQL Workshop → SQL Scripts**, execute `database/99_uninstall.sql`.

O script remove só os objetos que este projeto criou e pode ser executado mais
de uma vez sem erro.
