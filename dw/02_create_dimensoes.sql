/*===========================================================
 TABELA: DimTempo
===========================================================*/

CREATE TABLE DimTempo
(
    id_tempo_sk INT IDENTITY(1,1),

    data_completa DATE NOT NULL,

    dia TINYINT NOT NULL,

    mes TINYINT NOT NULL,

    nome_mes VARCHAR(20) NOT NULL,

    trimestre TINYINT NOT NULL,

    semestre TINYINT NOT NULL,

    ano SMALLINT NOT NULL,

    dia_semana VARCHAR(20) NOT NULL,

    fim_semana CHAR(1) NOT NULL,

    CONSTRAINT PK_DimTempo
        PRIMARY KEY (id_tempo_sk)
);
GO

USE RetailAnalyticsDW;
GO

/*=========================================================
    TABELA: DimCliente
=========================================================*/

CREATE TABLE DimCliente
(
    id_cliente_sk INT IDENTITY(1,1),

    id_cliente_nk INT NOT NULL,

    nome VARCHAR(150) NOT NULL,

    cpf CHAR(11) NOT NULL,

    email VARCHAR(150) NOT NULL,

    data_nascimento DATE NOT NULL,

    CONSTRAINT PK_DimCliente
        PRIMARY KEY (id_cliente_sk)
);
GO

USE RetailAnalyticsDW;
GO

/*=========================================================
    TABELA: DimProduto
=========================================================*/

CREATE TABLE DimProduto
(
    id_produto_sk INT IDENTITY(1,1),

    id_produto_nk INT NOT NULL,

    nome_produto VARCHAR(150) NOT NULL,

    descricao VARCHAR(200) NOT NULL,

    categoria VARCHAR(100) NOT NULL,

    fornecedor VARCHAR(150) NOT NULL,

    custo DECIMAL(10,2) NOT NULL,

    preco_venda DECIMAL(10,2) NOT NULL,

    status VARCHAR(20) NOT NULL,

    CONSTRAINT PK_DimProduto
        PRIMARY KEY (id_produto_sk)
);
GO

CREATE TABLE DimLoja
(
    id_loja_sk INT IDENTITY(1,1),

    id_loja_nk INT NOT NULL,

    nome_loja VARCHAR(150) NOT NULL,

    tipo_loja VARCHAR(30) NOT NULL,

    cidade VARCHAR(100) NOT NULL,

    estado CHAR(2) NOT NULL,

    CONSTRAINT PK_DimLoja
        PRIMARY KEY (id_loja_sk)
);
GO

CREATE TABLE DimFuncionario
(
    id_funcionario_sk INT IDENTITY(1,1),

    id_funcionario_nk INT NOT NULL,

    nome VARCHAR(150) NOT NULL,

    cargo VARCHAR(100) NOT NULL,

    salario DECIMAL(10,2) NOT NULL,

    status VARCHAR(10) NOT NULL,

    nome_loja VARCHAR(150) NOT NULL,

    CONSTRAINT PK_DimFuncionario
        PRIMARY KEY (id_funcionario_sk)
);
GO