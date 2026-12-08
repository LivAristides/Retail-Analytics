
# 📊 Retail Analytics – Data Warehouse & Business Intelligence

## 📌 Sobre o Projeto

O **Retail Analytics** é um projeto completo de Business Intelligence desenvolvido com o objetivo de simular um ambiente corporativo de análise de vendas.

O projeto contempla todas as etapas de uma solução analítica:

- Modelagem de um banco de dados transacional (OLTP);
- Desenvolvimento de consultas SQL, Views, Functions, Procedures e Triggers;
- Construção de um Data Warehouse utilizando Modelagem Dimensional (Star Schema);
- Processo ETL para carga das dimensões e da tabela fato;
- Validação da consistência dos dados;
- Desenvolvimento de dashboards interativos no Power BI.

O objetivo foi reproduzir um fluxo semelhante ao encontrado em projetos reais de BI e Engenharia de Dados.

---

# 🏗 Arquitetura da Solução

```mermaid
flowchart LR

A[(Banco OLTP<br/>RetailAnalytics)]

B[ETL]

C[(Data Warehouse<br/>RetailAnalyticsDW)]

D[Power BI]

A --> B
B --> C
C --> D
```

---

# 🧩 Modelo Conceitual

```mermaid
erDiagram
    CLIENTE ||--o{ PEDIDO : realiza
    FUNCIONARIO ||--o{ PEDIDO : atende
    LOJA ||--o{ PEDIDO : registra

    PEDIDO ||--|{ ITEM_PEDIDO : possui

    PRODUTO ||--o{ ITEM_PEDIDO : vendido_em

    CATEGORIA ||--o{ PRODUTO : classifica

    FORNECEDOR ||--o{ PRODUTO : fornece
```

---

# 🗃 DER (Modelo Lógico)

```mermaid
erDiagram

CLIENTE {
    int id_cliente PK
    string nome
    string cpf
    string email
    date data_nascimento
}

LOJA {
    int id_loja PK
    string nome_loja
    string cidade
    string estado
    string tipo_loja
}

FUNCIONARIO {
    int id_funcionario PK
    int id_loja FK
    string nome
    string cargo
    decimal salario
    string status
}

CATEGORIA {
    int id_categoria PK
    string nome_categoria
}

FORNECEDOR {
    int id_fornecedor PK
    string nome
    string cidade
    string estado
}

PRODUTO {
    int id_produto PK
    int id_categoria FK
    int id_fornecedor FK
    string nome
    decimal custo
    decimal preco_venda
    string status
}

PEDIDO {
    int id_pedido PK
    int id_cliente FK
    int id_funcionario FK
    int id_loja FK
    date data_pedido
}

ITEM_PEDIDO {
    int id_item PK
    int id_pedido FK
    int id_produto FK
    int quantidade
    decimal valor_unitario
    decimal desconto
}

CLIENTE ||--o{ PEDIDO : realiza
FUNCIONARIO ||--o{ PEDIDO : atende
LOJA ||--o{ PEDIDO : registra
PEDIDO ||--|{ ITEM_PEDIDO : possui
PRODUTO ||--o{ ITEM_PEDIDO : vendido
CATEGORIA ||--o{ PRODUTO : classifica
FORNECEDOR ||--o{ PRODUTO : fornece
```

---

# ⭐ Modelo Estrela (Data Warehouse)

```mermaid
erDiagram

DIMTEMPO {
    int id_tempo_sk PK
    date data_completa
    int dia
    int mes
    string nome_mes
    int trimestre
    int semestre
    int ano
}

DIMCLIENTE {
    int id_cliente_sk PK
    int id_cliente_nk
    string nome
}

DIMPRODUTO {
    int id_produto_sk PK
    int id_produto_nk
    string nome_produto
    string categoria
    string fornecedor
}

DIMLOJA {
    int id_loja_sk PK
    int id_loja_nk
    string nome_loja
    string cidade
    string estado
}

DIMFUNCIONARIO {
    int id_funcionario_sk PK
    int id_funcionario_nk
    string nome
    string cargo
}

FATOVENDAS {
    int id_venda_sk PK
    int id_tempo_sk FK
    int id_cliente_sk FK
    int id_produto_sk FK
    int id_loja_sk FK
    int id_funcionario_sk FK
    int quantidade
    decimal valor_total
    decimal lucro
}

DIMTEMPO ||--o{ FATOVENDAS : tempo
DIMCLIENTE ||--o{ FATOVENDAS : cliente
DIMPRODUTO ||--o{ FATOVENDAS : produto
DIMLOJA ||--o{ FATOVENDAS : loja
DIMFUNCIONARIO ||--o{ FATOVENDAS : funcionario
```

---

# ⚙ Processo ETL

O processo ETL foi desenvolvido para transferir os dados do banco transacional para o Data Warehouse.

As principais etapas foram:

- Extração dos dados do banco OLTP;
- Transformação dos dados para o modelo dimensional;
- Conversão das Natural Keys (NK) em Surrogate Keys (SK);
- Cálculo das métricas da tabela fato;
- Validação dos dados carregados.

---

# 📁 Estrutura do Projeto

```text
Retail-Analytics/

docs/
│
├── dashboard_geral.png
├── dashboard_produtos.png
├── dashboard_clientes.png
├── dashboard_lojas.png
├── dashboard_funcionarios.png

oltp/
│
├── criação do banco
├── tabelas
├── inserts
├── procedures
├── views
├── functions
└── triggers

dw/
│
├── criação do Data Warehouse
├── DimTempo
├── DimCliente
├── DimProduto
├── DimLoja
├── DimFuncionario
└── FatoVendas

etl/
│
├── carga das dimensões
├── carga da tabela fato
└── validações

powerbi/
│
└── RetailAnalytics.pbix

README.md
```

---

# 📊 Dashboards

O projeto possui dashboards desenvolvidos no Power BI para análise de vendas.

## Dashboard de Vendas

> Inserir imagem

![Dashboard Executivo](docs/dashboard_geral_vendas.png)

---

## Dashboard de Produtos

> Inserir imagem

![Produtos](docs/dashboard_geral_produtos.png)

---

## Dashboard de Clientes

> Inserir imagem

![Clientes](docs/dashboard_geral_clientes.png)

---

## Dashboard de Lojas

> Inserir imagem

![Lojas](docs/dashboard_geral_lojas.png)

---

## Dashboard de Funcionários

> Inserir imagem

![Funcionários](docs/dashboard_geral_funcionarios.png)

---

# 📈 Indicadores

Os dashboards permitem acompanhar indicadores como:

- Receita Total
- Lucro Total
- Quantidade Vendida
- Ticket Médio
- Margem de Lucro
- Top Produtos
- Top Clientes
- Ranking de Funcionários
- Ranking de Lojas
- Evolução das vendas por período

---

# 🛠 Tecnologias Utilizadas

- SQL Server
- T-SQL
- Power BI
- Modelagem Relacional
- Modelagem Dimensional (Star Schema)
- ETL
- Git
- GitHub
- Mermaid

---

# 🚀 Como Executar

1. Clone o repositório.
2. Execute os scripts do diretório **oltp/** para criar o banco transacional.
3. Execute os scripts do diretório **dw/** para criar o Data Warehouse.
4. Execute os scripts do diretório **etl/** para carregar as dimensões e a tabela fato.
5. Abra o arquivo **RetailAnalytics.pbix** no Power BI Desktop.
6. Atualize a conexão com o SQL Server.

---

# 📚 Principais Conceitos Aplicados

- Banco de Dados Relacional
- SQL Avançado
- Procedures
- Functions
- Triggers
- Views
- ETL
- Data Warehouse
- Star Schema
- Surrogate Keys
- Natural Keys
- Modelagem Dimensional
- Business Intelligence
- Power BI

---

# 👩‍💻 Desenvolvido por

**Lívia**

Projeto desenvolvido para fins de estudo e composição de portfólio em Banco de Dados, Business Intelligence e Engenharia de Dados.
