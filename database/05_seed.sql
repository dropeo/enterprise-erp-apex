--------------------------------------------------------------------------------
-- Enterprise ERP (Oracle APEX)
-- 05_seed.sql: fictitious but realistic demo data.
--
-- Master data is inserted directly. Every sale, payment, cancellation and
-- stock movement goes through PKG_FATURACAO / PKG_ESTOQUE, so the demo data
-- obeys the same rules as the app (gap-free numbers, stock never negative).
--
-- DBMS_RANDOM uses a fixed seed: the same install produces the same data
-- relative to the install date. All names, NIFs and e-mails are fictitious.
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
-- Users and roles
--------------------------------------------------------------------------------
insert into erp_usuarios (username, perfil) values ('ADMIN_DEMO',    'ADMIN');
insert into erp_usuarios (username, perfil) values ('GERENTE_DEMO',  'GERENTE');
insert into erp_usuarios (username, perfil) values ('VENDEDOR_DEMO', 'VENDEDOR');

-- Public demo password, shown on the login page and in the README: these
-- accounts only exist to let visitors try each role on fictitious data.
begin
  pkg_seguranca.definir_senha('ADMIN_DEMO',    'Demo@2026');
  pkg_seguranca.definir_senha('GERENTE_DEMO',  'Demo@2026');
  pkg_seguranca.definir_senha('VENDEDOR_DEMO', 'Demo@2026');
end;
/

-- Whoever runs the script (the APEX developer in SQL Workshop) becomes ADMIN,
-- so the app is usable straight after install.
insert into erp_usuarios (username, perfil)
select upper(pkg_auditoria.usuario_atual), 'ADMIN'
  from dual
 where upper(pkg_auditoria.usuario_atual) not in ('ADMIN_DEMO', 'GERENTE_DEMO', 'VENDEDOR_DEMO');

--------------------------------------------------------------------------------
-- Departments, positions, employees
--------------------------------------------------------------------------------
insert into erp_departamentos (nome) values ('Direção');
insert into erp_departamentos (nome) values ('Comercial');
insert into erp_departamentos (nome) values ('Financeiro');
insert into erp_departamentos (nome) values ('Logística');
insert into erp_departamentos (nome) values ('Recursos Humanos');
insert into erp_departamentos (nome) values ('Tecnologia');

insert into erp_cargos (nome, salario_base) values ('Diretor Geral',        4500);
insert into erp_cargos (nome, salario_base) values ('Gestor Comercial',     2800);
insert into erp_cargos (nome, salario_base) values ('Vendedor',             1300);
insert into erp_cargos (nome, salario_base) values ('Contabilista',         1800);
insert into erp_cargos (nome, salario_base) values ('Técnico de Armazém',   1100);
insert into erp_cargos (nome, salario_base) values ('Técnico de RH',        1400);
insert into erp_cargos (nome, salario_base) values ('Programador',          2200);

declare
  procedure func (
    p_nome     varchar2,
    p_email    varchar2,
    p_cargo    varchar2,
    p_depto    varchar2,
    p_salario  number,
    p_meses    number,
    p_username varchar2 default null,
    p_ativo    char default 'S'
  ) is
  begin
    insert into erp_funcionarios (nome, email, username, cargo_id, departamento_id, salario, data_admissao, ativo)
    select p_nome, p_email, p_username, c.cargo_id, d.departamento_id, p_salario,
           add_months(trunc(sysdate), -p_meses), p_ativo
      from erp_cargos c, erp_departamentos d
     where c.nome = p_cargo and d.nome = p_depto;
  end;
begin
  func('Helena Matos',      'helena.matos@empresa.example',      'Diretor Geral',      'Direção',          4500, 96);
  func('Rui Carvalho',      'rui.carvalho@empresa.example',      'Gestor Comercial',   'Comercial',        2900, 60, 'GERENTE_DEMO');
  func('Marta Lopes',       'marta.lopes@empresa.example',       'Vendedor',           'Comercial',        1350, 30, 'VENDEDOR_DEMO');
  func('Tiago Ferreira',    'tiago.ferreira@empresa.example',    'Vendedor',           'Comercial',        1300, 22);
  func('Inês Rodrigues',    'ines.rodrigues@empresa.example',    'Vendedor',           'Comercial',        1400, 41);
  func('Bruno Almeida',     'bruno.almeida@empresa.example',     'Vendedor',           'Comercial',        1300, 9);
  func('Catarina Sousa',    'catarina.sousa@empresa.example',    'Contabilista',       'Financeiro',       1850, 55);
  func('Pedro Nogueira',    'pedro.nogueira@empresa.example',    'Contabilista',       'Financeiro',       1800, 14);
  func('Joana Pires',       'joana.pires@empresa.example',       'Técnico de Armazém', 'Logística',        1150, 36);
  func('André Costa',       'andre.costa@empresa.example',       'Técnico de Armazém', 'Logística',        1100, 7);
  func('Sofia Martins',     'sofia.martins@empresa.example',     'Técnico de RH',      'Recursos Humanos', 1450, 48);
  func('Miguel Ribeiro',    'miguel.ribeiro@empresa.example',    'Programador',        'Tecnologia',       2300, 26);
  func('Beatriz Gomes',     'beatriz.gomes@empresa.example',     'Programador',        'Tecnologia',       2200, 11);
  func('Nuno Teixeira',     'nuno.teixeira@empresa.example',     'Vendedor',           'Comercial',        1300, 50, p_ativo => 'N');
end;
/

--------------------------------------------------------------------------------
-- Customers
--------------------------------------------------------------------------------
declare
  type t_lista is table of varchar2(100);
  l_empresas t_lista := t_lista(
    'Atlântico Consultoria', 'Douro Engenharia', 'Tejo Logística', 'Minho Têxteis', 'Serra Construções',
    'Alfama Design', 'Ribeira Restauração', 'Lusotec Sistemas', 'Costa Verde Imobiliária', 'Mondego Saúde',
    'Planalto Agro', 'Farol Seguros', 'Algarve Turismo', 'Bairro Alto Studio', 'Estrela Educação',
    'Gaia Metalúrgica', 'Sintra Eventos', 'Aveiro Cerâmicas', 'Évora Vinhos', 'Coimbra Advogados',
    'Braga Mobiliário', 'Leiria Plásticos', 'Viseu Farmácia', 'Setúbal Pescas', 'Faro Clínica Dentária',
    'Porto Digital', 'Lisboa Contabilidade', 'Madeira Hotelaria', 'Açores Energia', 'Guarda Transportes',
    'Castelo Branco Têxtil', 'Beja Agrícola', 'Santarém Logística', 'Portalegre Cortiça', 'Viana Náutica',
    'Bragança Serviços', 'Covilhã Lanifícios', 'Tomar Gráfica', 'Cascais Marketing', 'Oeiras Software'
  );
  l_cidades t_lista := t_lista(
    'Lisboa', 'Porto', 'Braga', 'Coimbra', 'Aveiro', 'Faro', 'Évora', 'Leiria', 'Setúbal', 'Viseu'
  );
  l_slug   varchar2(100);
  l_cidade varchar2(100);
begin
  for i in 1 .. l_empresas.count loop
    l_cidade := l_cidades(mod(i - 1, l_cidades.count) + 1);
    l_slug := translate(lower(replace(l_empresas(i), ' ', '.')), 'ãâáàêéíóôõúç', 'aaaaeeiooouc');
    insert into erp_clientes (nome, nif, email, telefone, cidade, ativo)
    values (
      l_empresas(i),
      -- 5xxxxxxxx is the range for companies; numbers are fictitious.
      to_char(500000000 + i * 1234567),
      'geral@' || l_slug || '.example',
      '+351 2' || lpad(mod(i * 7919, 100000000), 8, '0'),
      l_cidade,
      case when i = 40 then 'N' else 'S' end
    );
  end loop;
end;
/

--------------------------------------------------------------------------------
-- Categories and products
--------------------------------------------------------------------------------
insert into erp_categorias (nome) values ('Computadores');
insert into erp_categorias (nome) values ('Periféricos');
insert into erp_categorias (nome) values ('Redes');
insert into erp_categorias (nome) values ('Escritório');
insert into erp_categorias (nome) values ('Mobiliário');
insert into erp_categorias (nome) values ('Software');
insert into erp_categorias (nome) values ('Livros Técnicos');

declare
  procedure prod (p_sku varchar2, p_nome varchar2, p_cat varchar2, p_preco number, p_custo number,
                  p_iva number, p_min number) is
  begin
    insert into erp_produtos (sku, nome, categoria_id, preco, custo, taxa_iva, stock_minimo)
    select p_sku, p_nome, categoria_id, p_preco, p_custo, p_iva, p_min
      from erp_categorias where nome = p_cat;
  end;
begin
  prod('CMP-001', 'Portátil 14" i5 16GB',         'Computadores',    749.00, 560.00, 23, 5);
  prod('CMP-002', 'Portátil 15" i7 32GB',         'Computadores',   1199.00, 905.00, 23, 3);
  prod('CMP-003', 'Desktop Mini i5',              'Computadores',    589.00, 430.00, 23, 4);
  prod('CMP-004', 'Monitor 24" Full HD',          'Computadores',    139.00,  92.00, 23, 8);
  prod('CMP-005', 'Monitor 27" 4K',               'Computadores',    329.00, 240.00, 23, 4);
  prod('PER-001', 'Teclado sem fios',             'Periféricos',      34.90,  18.50, 23, 15);
  prod('PER-002', 'Rato ergonómico',              'Periféricos',      29.90,  14.20, 23, 15);
  prod('PER-003', 'Headset com microfone',        'Periféricos',      59.00,  31.00, 23, 10);
  prod('PER-004', 'Webcam Full HD',               'Periféricos',      49.00,  26.50, 23, 10);
  prod('PER-005', 'Docking station USB-C',        'Periféricos',     119.00,  74.00, 23, 6);
  prod('PER-006', 'Impressora laser monocromática','Periféricos',    179.00, 121.00, 23, 4);
  prod('RED-001', 'Router Wi-Fi 6',               'Redes',           129.00,  82.00, 23, 5);
  prod('RED-002', 'Switch 24 portas gigabit',     'Redes',           219.00, 150.00, 23, 3);
  prod('RED-003', 'Cabo de rede Cat6 (3 m)',      'Redes',             6.90,   2.10, 23, 40);
  prod('RED-004', 'Access point empresarial',     'Redes',           169.00, 112.00, 23, 4);
  prod('ESC-001', 'Resma papel A4 (500 folhas)',  'Escritório',        5.49,   3.10, 23, 50);
  prod('ESC-002', 'Toner compatível',             'Escritório',       44.00,  21.00, 23, 12);
  prod('ESC-003', 'Agrafador profissional',       'Escritório',       18.90,   8.40, 23, 10);
  prod('ESC-004', 'Quadro branco 120x90',         'Escritório',       74.00,  41.00, 23, 3);
  prod('MOB-001', 'Cadeira ergonómica',           'Mobiliário',      249.00, 158.00, 23, 4);
  prod('MOB-002', 'Secretária elevatória',        'Mobiliário',      429.00, 290.00, 23, 2);
  prod('MOB-003', 'Bloco de gavetas',             'Mobiliário',      119.00,  70.00, 23, 3);
  prod('SOF-001', 'Licença suite de escritório',  'Software',         99.00,  62.00, 23, 20);
  prod('SOF-002', 'Antivírus empresarial (1 ano)','Software',         39.00,  21.00, 23, 25);
  prod('SOF-003', 'Licença ERP adicional',        'Software',        290.00, 120.00, 23, 5);
  prod('LIV-001', 'Livro: Oracle SQL na Prática', 'Livros Técnicos',  32.00,  19.00,  6, 6);
  prod('LIV-002', 'Livro: PL/SQL Avançado',       'Livros Técnicos',  38.00,  23.00,  6, 6);
  prod('LIV-003', 'Livro: Gestão de Projetos',    'Livros Técnicos',  27.50,  16.00,  6, 6);
end;
/

-- A discontinued product: kept for history, cannot be sold.
insert into erp_produtos (sku, nome, categoria_id, preco, custo, taxa_iva, stock_minimo, ativo)
select 'CMP-900', 'Portátil 13" (descontinuado)', categoria_id, 499, 380, 23, 0, 'N'
  from erp_categorias where nome = 'Computadores';

--------------------------------------------------------------------------------
-- Six months of operations through the business packages
--------------------------------------------------------------------------------
declare
  c_dias       constant pls_integer := 182;
  l_inicio     date := trunc(sysdate) - c_dias;
  l_dia        date;
  l_emissao    date;
  l_fatura_id  number;
  l_produto_id number;
  l_qtd        number;
  l_stock      number;
  l_minimo     number;
  l_por_dia    number;
  l_emitida    boolean;
  l_salarios   number;

  type t_ids is table of number;
  l_clientes   t_ids;
  l_vendedores t_ids;
  l_produtos   t_ids;

  function sortear (p_ids t_ids) return number is
  begin
    return p_ids(trunc(dbms_random.value(1, p_ids.count + 1)));
  end;

  procedure despesa (p_descricao varchar2, p_categoria varchar2, p_valor number, p_data date) is
  begin
    if p_data between l_inicio and trunc(sysdate) then
      insert into erp_despesas (descricao, categoria, valor, data_despesa)
      values (p_descricao, p_categoria, p_valor, p_data);
    end if;
  end;
begin
  dbms_random.seed(20260614);

  select cliente_id bulk collect into l_clientes from erp_clientes where ativo = 'S' order by cliente_id;
  select f.funcionario_id bulk collect into l_vendedores
    from erp_funcionarios f join erp_cargos c on c.cargo_id = f.cargo_id
   where c.nome in ('Vendedor', 'Gestor Comercial') and f.ativo = 'S'
   order by f.funcionario_id;
  select produto_id bulk collect into l_produtos from erp_produtos where ativo = 'S' order by produto_id;

  -- Opening stock.
  for p in (select produto_id, stock_minimo from erp_produtos where ativo = 'S') loop
    pkg_estoque.registrar_entrada(p.produto_id, p.stock_minimo * 4 + 10, 'Inventário inicial', p_data => l_inicio);
  end loop;

  for d in 0 .. c_dias - 1 loop
    l_dia := l_inicio + d;
    continue when to_char(l_dia, 'DY', 'NLS_DATE_LANGUAGE=ENGLISH') in ('SAT', 'SUN');

    -- Business grows over the half year, so the sales chart trends upwards.
    l_por_dia := trunc(dbms_random.value(1, 3 + d / 60));

    for n in 1 .. l_por_dia loop
      -- Issue times rise through the day: numbers must follow dates.
      l_emissao := l_dia + (9 + (n - 1 + dbms_random.value) * 9 / l_por_dia) / 24;
      l_fatura_id := pkg_faturacao.criar_rascunho(sortear(l_clientes), sortear(l_vendedores));

      for k in 1 .. trunc(dbms_random.value(1, 5)) loop
        l_produto_id := sortear(l_produtos);
        l_qtd := trunc(dbms_random.value(1, 6));

        -- Restock from the supplier when a sale would empty the shelf.
        select stock_atual, stock_minimo into l_stock, l_minimo
          from erp_produtos where produto_id = l_produto_id;
        if l_stock - l_qtd < l_minimo and dbms_random.value < 0.85 then
          pkg_estoque.registrar_entrada(l_produto_id, l_minimo * 3 + l_qtd, 'Reposição de fornecedor',
                                        p_data => l_emissao - 1 / 24);
        end if;

        pkg_faturacao.adicionar_item(l_fatura_id, l_produto_id, l_qtd);
      end loop;

      begin
        pkg_faturacao.emitir(l_fatura_id, l_emissao);
        l_emitida := true;
      exception
        when pkg_estoque.e_stock_insuficiente then
          -- Lost sale: the order stays as a draft, as it would in real life.
          l_emitida := false;
      end;

      if not l_emitida then
        null;
      elsif dbms_random.value < 0.03 then
        pkg_faturacao.cancelar(l_fatura_id, 'Pedido anulado pelo cliente');
      elsif l_emissao + 30 < sysdate and dbms_random.value < 0.9 then
        pkg_faturacao.marcar_paga(l_fatura_id, l_emissao + trunc(dbms_random.value(3, 30)));
      end if;
    end loop;
  end loop;

  -- Monthly expenses. Only what falls inside the sales period is booked:
  -- future bills (this month's salaries) would make the current month look
  -- like a loss against half a month of sales.
  for m in 0 .. 6 loop
    l_dia := add_months(trunc(l_inicio, 'MM'), m);
    exit when l_dia > sysdate;
    select sum(salario) into l_salarios from erp_funcionarios where ativo = 'S';
    despesa('Salários ' || to_char(l_dia, 'MM/YYYY'), 'SALARIOS', l_salarios, last_day(l_dia));
    despesa('Renda do escritório', 'RENDA', 2400, l_dia + 4);
    despesa('Campanhas digitais', 'MARKETING', round(dbms_random.value(600, 1800), 2), l_dia + 10);
    despesa('Eletricidade, água e internet', 'SERVICOS', round(dbms_random.value(420, 690), 2), l_dia + 14);
    despesa('Compras a fornecedores', 'FORNECEDORES', round(dbms_random.value(9000, 16000), 2), l_dia + 20);
  end loop;
end;
/

commit;
