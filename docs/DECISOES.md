# Decisões técnicas

Cada escolha do projeto, as alternativas consideradas e por que foram descartadas.

---

## 1. Regras de negócio no banco (packages PL/SQL)

**Escolha:** toda a lógica de faturação e estoque fica em `pkg_faturacao` e `pkg_estoque`. As páginas APEX só chamam os packages.

**Alternativas:**
- *Lógica nos processos das páginas APEX.* Descartada: a regra fica espalhada pelas páginas, se repete e não pode ser testada sozinha. Uma API REST (ORDS) ou um script passaria por cima das regras.
- *Lógica em triggers.* Descartada: triggers escondem efeitos colaterais, dificultam a depuração e a ordem entre eles é frágil. Aqui os triggers só auditam e normalizam dados.

**Por quê:** um único ponto de entrada, testável, que vale para qualquer cliente. É o padrão "thick database" recomendado pela Oracle.

## 2. Numeração de faturas sem falhas

**Escolha:** a tabela `erp_series_fatura` guarda o último número por ano. A emissão faz `UPDATE ... RETURNING` nessa linha, o que a bloqueia até o commit.

**Alternativas:**
- *Sequence do Oracle.* Descartada: as sequences não voltam atrás em rollback e usam cache, então deixam buracos (por exemplo 101, 102, 105). A lei de faturação (em Portugal, a certificação da AT) exige numeração sequencial sem falhas.
- *`MAX(numero) + 1`.* Descartada: duas sessões leem o mesmo máximo ao mesmo tempo e geram números duplicados.

**Custo aceite:** emissões no mesmo ano ficam em fila (serializadas). Para o volume de uma PME isto é irrelevante, e é o preço da conformidade.

**Detalhe:** se a linha do ano ainda não existe, duas sessões podem tentar criá-la. A segunda recebe `DUP_VAL_ON_INDEX` e faz o `UPDATE` em vez de falhar.

## 3. Numeração cronológica

**Escolha:** `emitir` recusa uma data anterior à da última fatura do ano (erro -20022). A verificação é feita com o lock do ano já obtido.

**Como surgiu:** a verificação de integridade do seed (`verificar_seed.sql`) encontrou 89 faturas com número fora da ordem das horas. Em vez de só corrigir o seed, transformei isto numa regra do package, com teste.

## 4. Emissão atômica (tudo ou nada)

**Escolha:** `emitir` cria um `SAVEPOINT` no início e faz `ROLLBACK TO` em qualquer erro antes de relançá-lo.

**Por quê:** no Oracle, uma chamada que falha desfaz só o próprio statement. Se quem chamou captura a exceção e continua (como o seed e os testes fazem), as saídas de estoque dos produtos anteriores ficariam gravadas. O savepoint garante que uma fatura com um produto em falta não deixa nada pela metade.

**Ordem:** o estoque é baixado antes de reservar o número, para que uma falta de estoque não consuma um número.

## 5. Concorrência no estoque

**Escolha:** cada movimento faz `SELECT ... FOR UPDATE` na linha do produto antes de validar e alterar. Os itens da fatura são processados `ORDER BY produto_id`.

**Alternativas:**
- *Ler o estoque e depois atualizar, sem lock.* Descartada: duas vendas simultâneas leriam o mesmo estoque e venderiam o que não existe (lost update).
- *Confiar só na CHECK constraint `stock_atual >= 0`.* Mantida como última defesa, mas a mensagem de erro seria genérica. O package dá uma mensagem clara com o disponível e o pedido.

**Por que a ordem fixa:** se a fatura A bloqueia os produtos 1 e 2 e a fatura B bloqueia 2 e 1, há deadlock. Bloquear sempre na mesma ordem elimina este caso.

## 6. Livro de estoque só de inserção

**Escolha:** `erp_mov_estoque` regista cada entrada e saída, e um trigger recusa `UPDATE`/`DELETE`. O `stock_atual` no produto é um valor desnormalizado, mantido só pelo `pkg_estoque`.

**Alternativa:** *calcular o estoque sempre a partir dos movimentos.* Descartada para leitura: listar produtos com estoque exigiria agregar a tabela toda. O valor desnormalizado é rápido, e a verificação `stock atual = soma dos movimentos` prova que os dois batem.

## 7. Preço e IVA congelados na linha

**Escolha:** ao adicionar um item, o preço e a taxa de IVA do produto são copiados para `erp_fatura_itens`.

**Por quê:** se o preço do produto mudar amanhã, as faturas de ontem não podem mudar. Há um teste para isto.

## 8. Arredondamento do IVA por linha

**Escolha:** o IVA é calculado e arredondado ao cêntimo em cada linha (`ROUND(valor * taxa / 100, 2)`), e o total é a soma das linhas.

**Alternativa:** arredondar só no total. Descartada: o total deixaria de bater com a soma das linhas impressas na fatura.

## 9. Rascunho como pedido

**Escolha:** o pedido é uma fatura em estado `RASCUNHO`. Emitir transforma-o em fatura.

**Alternativa:** tabelas separadas de pedidos e faturas. Descartada para o escopo do projeto: duplicaria a estrutura de itens sem acrescentar regra nova. Numa versão maior, com orçamentos e entregas parciais, faria sentido separar.

**Consequência:** um rascunho não reserva estoque. O estoque só é validado e baixado na emissão.

## 10. Fatura paga não pode ser cancelada

**Escolha:** só faturas `EMITIDA` podem ser canceladas. O número mantém-se na série.

**Por quê:** na vida real, anular uma fatura paga exige uma nota de crédito, que está fora do escopo. Apagar ou renumerar uma fatura emitida quebraria a sequência.

## 11. Auditoria por triggers com JSON

**Escolha:** um trigger `AFTER ... FOR EACH ROW` por tabela chama `pkg_auditoria.registrar` com o antes e o depois em JSON (`JSON_OBJECT`). Um trigger impede alterar ou apagar o log.

**Alternativas:**
- *Uma coluna por campo auditado.* Descartada: cada nova coluna exigiria mudar a tabela de auditoria.
- *Flashback Data Archive / Unified Auditing.* Descartadas: exigem privilégios de DBA que não existem no apex.oracle.com.
- *`PRAGMA AUTONOMOUS_TRANSACTION` no registo.* Descartada de propósito: o log mostraria alterações que sofreram rollback e nunca aconteceram.

**Quem alterou:** `SYS_CONTEXT('APEX$SESSION', 'APP_USER')` quando a chamada vem do app; senão, o usuário do banco.

**Limite:** o trigger de faturas só dispara em colunas de status e numeração, para não gerar um registo a cada recálculo de totais de um rascunho.

## 12. Testes em PL/SQL puro em vez de utPLSQL

**Escolha:** um script com asserções próprias (`assert_eq`, `assert_true`, `assert_erro`), cada teste dentro de um savepoint com rollback.

**Alternativa:** utPLSQL, o framework padrão. Descartada: precisa de ser instalado num esquema com privilégios que o apex.oracle.com não dá. Os testes não poderiam rodar no mesmo ambiente do app.

**Por quê:** zero dependências, roda em qualquer Oracle, e os testes criam os próprios dados (fixtures), então não dependem do seed nem uns dos outros.

## 13. Oracle em Docker para testes e CI

**Escolha:** `gvenzl/oracle-free` no `docker-compose.yml` e o mesmo `scripts/test.sh` local e no GitHub Actions.

**Alternativas:**
- *Testar só no apex.oracle.com.* Descartada: não dá para automatizar no CI.
- *Oracle XE oficial.* Descartada: a imagem é maior e lenta a iniciar. A variante `slim-faststart` sobe em segundos.

**Ciclo:** instalar → testes → seed → verificações → desinstalar. Isto prova também que o uninstall funciona e que tudo pode ser instalado do zero.

## 14. Lint

**Escolha:** `editorconfig-checker` (encoding, fim de linha, espaços) e `ShellCheck` no script bash.

**Alternativa:** SQLFluff. Descartado: não tem dialeto Oracle/PL/SQL, e gerava falsos erros em `CREATE PACKAGE` e blocos anónimos.

**Ajuste:** a verificação do tamanho de indentação está desligada, porque o SQL alinha colunas de propósito (`select a,` / `       b`).

## 15. Erros da aplicação

**Escolha:** `RAISE_APPLICATION_ERROR` com códigos fixos e documentados no topo do `02_packages.sql` (-20001 argumento, -20002 não existe, -20010 estoque, -20020 status, -20021 sem itens, -20022 cronologia, -20030/-20031 imutabilidade).

**Por quê:** o APEX mostra a mensagem ao usuário sem stack trace, e os testes verificam o código exato do erro em vez de comparar texto.

## 16. Prefixo `ERP_` e nomes em português

**Escolha:** todas as tabelas e views começam por `ERP_`. Os nomes de negócio estão em português (como pedido no briefing), e os comentários técnicos em inglês.

**Por quê:** o workspace do apex.oracle.com é partilhado com outros objetos, e o prefixo evita colisões. O uninstall remove uma lista explícita de nomes, e não "tudo o que começa por ERP_", para nunca apagar algo que não criou.

## 17. Dashboard gerado em PL/SQL

**Escolha:** a Home tem uma única região "Dynamic Content" que chama `pkg_dashboard.render`. O package monta o HTML dos cartões, das listas e dos gráficos (SVG e CSS `conic-gradient`).

**Alternativas:**
- *Regiões nativas do APEX (Cards, Charts JET).* São mais "low-code", mas a configuração fica só dentro do app exportado, difícil de rever num diff e impossível de testar fora do APEX.
- *Biblioteca JS de gráficos.* Descartada: dependência externa a mais para quatro gráficos simples.

**Por quê:** o dashboard fica versionado como código, é revisto em pull request e tem testes (renderiza com dados e escapa HTML). Todo texto vindo do banco passa por `pkg_dashboard.esc`, e há um teste com um nome de funcionário malicioso (`<img onerror>`).

**Comparação justa:** os KPIs comparam o mês corrente até hoje com os mesmos dias do mês anterior. Comparar meio mês com um mês inteiro mostraria sempre uma queda falsa. Pelo mesmo motivo, o mês em curso aparece tracejado no gráfico.

## 18. Login próprio da aplicação

**Escolha:** autenticação "Custom" do APEX chamando `pkg_seguranca.autenticar`, com usuários na tabela `ERP_USUARIOS`. As senhas usam SHA-256 com salt por usuário e 1000 iterações (`STANDARD_HASH`).

**Alternativas:**
- *Contas do workspace APEX.* Descartadas: cada visitante precisaria de uma conta criada à mão, e a demo pública não funcionaria.
- *bcrypt/PBKDF2 via `DBMS_CRYPTO`.* Seria o ideal, mas o `DBMS_CRYPTO` não está disponível no apex.oracle.com. As iterações e o salt compensam em parte.

**Detalhes:** um usuário inexistente também paga o custo do hash, para que o tempo de resposta não revele quais usuários existem. A senha da demo é pública de propósito, porque as contas só veem dados fictícios.

## 19. Permissões por perfil no APEX

**Escolha:** dois authorization schemes, "Gestão" (ADMIN e GERENTE) e "Administração" (só ADMIN), ambos chamando `pkg_seguranca.tem_perfil`. Aplicados por página, por botão (Cancelar fatura, Excluir cliente) e por item do menu, que some para quem não tem acesso.

**Alternativas:**
- *Contas e grupos do workspace APEX.* Descartadas pelo mesmo motivo do login: a demo pública não funcionaria.
- *Esconder só o menu.* Insuficiente: a página continuaria acessível pela URL. A verificação na página e no botão é a que protege.

**Por quê:** o perfil vem da tabela `ERP_USUARIOS`, o mesmo lugar que o login usa, e a regra fica num único package testado. O estoque é só leitura no formulário de produto: muda apenas por movimentos e faturas, para o livro de estoque bater sempre.

## 20. Segurança

- **Sem SQL dinâmico com entrada do usuário.** O uninstall usa uma lista fixa e `DBMS_ASSERT.SIMPLE_SQL_NAME`; o link do dashboard chama `apex_page.get_url` com bind variables, para o package compilar também fora do APEX.
- **`AUTHID DEFINER`** nos packages: o app só precisa de executar o package, não de ter acesso direto às tabelas.
- **Senhas** só no `.env` (fora do git). O CI gera senhas aleatórias por execução, e o script passa a senha ao `sqlplus` por stdin, não pela linha de comando.
- **GitHub Actions fixado por SHA** e `permissions: contents: read`.
- **Porta do Oracle local** publicada só em `127.0.0.1`.
