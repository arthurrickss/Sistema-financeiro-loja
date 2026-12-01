# Loja de Eletrônicos — Projeto de Banco de Dados (MySQL)

Projeto acadêmico que modela o banco de dados de uma loja de eletrônicos e informática, dividido em três áreas — **Estoque**, **Comercial** e **RH** — com controle de acesso por cargo usando usuários e roles.

## 📂 Estrutura

```
.
├── databaseESTOQUE.sql    # Categorias e produtos + consultas de análise
├── databaseCOMERICAL.sql  # Clientes, vendedores, pedidos e itens de pedido
├── databaseRH.sql         # Cargos, funcionários, vendedores e folha de pagamento
├── setorUSUARIOS.sql      # Usuários, roles por cargo e permissões
└── README.md
```

## 🗄️ Modelo de dados

### Estoque (`db_loja_estoque`)

| Tabela          | Descrição                                      | Registros |
|-----------------|------------------------------------------------|-----------|
| `TB_CATEGORIA`  | Categorias de produtos (Informática, Games…)   | 30        |
| `TB_PRODUTO`    | Produtos com categoria e preço unitário        | 300       |

### Comercial (`db_loja_comercial`)

| Tabela                 | Descrição                                          | Registros |
|------------------------|----------------------------------------------------|-----------|
| `TB_CLIENTE`           | Clientes com CPF e endereço completo               | 200       |
| `TB_CLIENTE_TELEFONE`  | Telefones dos clientes (um cliente, vários números)| ~300      |
| `TB_VENDEDOR`          | Vendedores da loja                                 | 30        |
| `TB_PEDIDO`            | Pedidos com data, cliente e vendedor (2026)        | 1.000     |
| `TB_ITEM_PEDIDO`       | Itens de cada pedido (produto, quantidade, preço)  | ~3.500    |

### RH (`db_loja_rh`)

| Tabela                   | Descrição                                                  | Registros |
|--------------------------|------------------------------------------------------------|-----------|
| `TB_CARGO`               | Cargos, departamentos e piso salarial                      | 12        |
| `TB_FUNCIONARIOS`        | Funcionários, admissão, desligamento, status e turno       | 57        |
| `TB_VENDEDOR`            | Dados comerciais do vendedor (comissão e meta mensal)      | 22        |
| `TB_HISTORICO_SALARIAL`  | Folha de pagamento mês a mês (proventos e descontos)       | 1.110     |

### Relacionamentos principais

```
TB_CATEGORIA 1───N TB_PRODUTO
TB_CLIENTE   1───N TB_CLIENTE_TELEFONE
TB_CLIENTE   1───N TB_PEDIDO N───1 TB_VENDEDOR
TB_PEDIDO    1───N TB_ITEM_PEDIDO N───1 TB_PRODUTO
TB_CARGO     1───N TB_FUNCIONARIOS 1───N TB_HISTORICO_SALARIAL
TB_FUNCIONARIOS 1───1 TB_VENDEDOR (RH)
```

## 🔐 Controle de acesso

O script `setorUSUARIOS.sql` cria 40 usuários e 9 roles, uma por cargo:

| Role               | Permissões                                                         |
|--------------------|--------------------------------------------------------------------|
| `r_dba`            | Todos os privilégios, com `GRANT OPTION`                           |
| `r_ti`, `r_rh`     | `SELECT`, `INSERT`, `UPDATE` em todos os bancos                    |
| `r_gerente`        | Somente leitura em todos os bancos                                 |
| `r_supervisor`     | Somente leitura em todos os bancos                                 |
| `r_vendedor`       | Leitura na loja + inserção em pedidos, itens, produtos e categorias|
| `r_chefe_estoque`  | Leitura na loja + inserção em pedidos, itens, produtos e categorias|
| `r_estoquista`     | Leitura na loja + inserção em pedidos, itens e produtos            |
| `r_caixa`          | Leitura na loja + inserção em produtos                             |

## ⚙️ Recursos demonstrados

- **Chaves primárias compostas** (`TB_ITEM_PEDIDO`, `TB_CLIENTE_TELEFONE`) e **chaves estrangeiras**
- **Funções de agregação**: `COUNT`, `SUM`, `AVG`, `MAX`, `MIN` com `GROUP BY` e `HAVING`
- **Verificação de qualidade dos dados**: registros órfãos com `LEFT JOIN … IS NULL`, campos nulos ou vazios, CPFs duplicados, preços zerados ou negativos
- **Consultas ao `information_schema`** para contar tabelas e colunas
- **Paginação** com `LIMIT` e `OFFSET`
- **View** (`VW_FUNCIONARIOS`) tratando datas de desligamento nulas com `IFNULL`
- **Índices B-Tree** e comparação com *full table scan* usando `EXPLAIN` / `EXPLAIN ANALYZE`
- **Alterações de estrutura** com `ALTER TABLE … MODIFY`
- **Folha de pagamento realista**: admissões proporcionais, 13º salário, horas extras, comissões, rescisões e lançamentos *outliers* marcados para análise

## 🚀 Como executar

Pré-requisito: MySQL 8.0 ou superior (necessário para roles e `EXPLAIN ANALYZE`).

1. Crie os bancos:
   ```sql
   CREATE DATABASE IF NOT EXISTS db_loja_estoque;
   CREATE DATABASE IF NOT EXISTS db_loja_comercial;
   CREATE DATABASE IF NOT EXISTS db_loja_rh;
   ```
2. Execute os scripts nesta ordem (o Comercial depende dos produtos do Estoque):
   ```bash
   mysql -u root -p db_loja_estoque   < databaseESTOQUE.sql
   mysql -u root -p db_loja_comercial < databaseCOMERICAL.sql
   mysql -u root -p db_loja_rh        < databaseRH.sql
   mysql -u root -p                   < setorUSUARIOS.sql
   ```
3. Confira as permissões de uma role:
   ```sql
   SHOW GRANTS FOR 'r_vendedor'@'%';
   ```

## 👥 Autores

- Arthur Ricardo Santos
- Igor Kauã do Nascimento Ramos
- Lucas de Moraes Silva
- Nycolas Matheus Santiago
- Thiago Rodrigues da Silva
