USE RetailAnalyticsDW;
GO

/*=========================================================
    TABELA: FatoVendas
=========================================================*/

CREATE TABLE FatoVendas
(
    id_venda_sk INT IDENTITY(1,1),

    id_tempo_sk INT NOT NULL,

    id_cliente_sk INT NOT NULL,

    id_produto_sk INT NOT NULL,

    id_funcionario_sk INT NOT NULL,

    id_loja_sk INT NOT NULL,

    quantidade INT NOT NULL,

    valor_unitario DECIMAL(10,2) NOT NULL,

    desconto DECIMAL(10,2) NOT NULL,

    valor_total DECIMAL(10,2) NOT NULL,

    lucro DECIMAL(10,2) NOT NULL,

    CONSTRAINT PK_FatoVendas
        PRIMARY KEY (id_venda_sk),

    CONSTRAINT FK_Fato_DimTempo
        FOREIGN KEY (id_tempo_sk)
        REFERENCES DimTempo(id_tempo_sk),

    CONSTRAINT FK_Fato_DimCliente
        FOREIGN KEY (id_cliente_sk)
        REFERENCES DimCliente(id_cliente_sk),

    CONSTRAINT FK_Fato_DimProduto
        FOREIGN KEY (id_produto_sk)
        REFERENCES DimProduto(id_produto_sk),

    CONSTRAINT FK_Fato_DimFuncionario
        FOREIGN KEY (id_funcionario_sk)
        REFERENCES DimFuncionario(id_funcionario_sk),

    CONSTRAINT FK_Fato_DimLoja
        FOREIGN KEY (id_loja_sk)
        REFERENCES DimLoja(id_loja_sk)
);
GO