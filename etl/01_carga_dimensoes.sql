USE RetailAnalyticsDW;
GO

/*=========================================================
    POPULAÇÃO DA DIMENSÃO TEMPO
=========================================================*/

DECLARE @Data DATE;
DECLARE @DataFinal DATE;

SET @Data = '2022-01-01';
SET @DataFinal = '2026-12-31';

WHILE @Data <= @DataFinal
BEGIN

    INSERT INTO DimTempo
    (
        data_completa,
        dia,
        mes,
        nome_mes,
        trimestre,
        semestre,
        ano,
        dia_semana,
        fim_semana
    )
    VALUES
    (
        @Data,

        DAY(@Data),

        MONTH(@Data),

        DATENAME(MONTH, @Data),

        DATEPART(QUARTER, @Data),

        CASE
            WHEN MONTH(@Data) <= 6 THEN 1
            ELSE 2
        END,

        YEAR(@Data),

        DATENAME(WEEKDAY, @Data),

        CASE
            WHEN DATEPART(WEEKDAY, @Data) IN (1,7)
                THEN 'S'
            ELSE 'N'
        END
    );

    SET @Data = DATEADD(DAY,1,@Data);

END;

GO

USE RetailAnalyticsDW;
GO

/*=========================================================
    CARGA DA DIMENSÃO CLIENTE
=========================================================*/

INSERT INTO DimCliente
(
    id_cliente_nk,
    nome,
    cpf,
    email,
    data_nascimento
)

SELECT

    id_cliente,

    nome,

    cpf,

    email,

    data_nascimento

FROM RetailAnalytics.dbo.Cliente;
GO

USE RetailAnalyticsDW;
GO

/*=========================================================
    CARGA DA DIMENSÃO PRODUTO
=========================================================*/

INSERT INTO DimProduto
(
    id_produto_nk,
    nome_produto,
    descricao,
    categoria,
    fornecedor,
    custo,
    preco_venda,
    status
)

SELECT

    p.id_produto,

    p.nome,

    p.descricao,

    c.nome_categoria,

    f.nome,

    p.custo,

    p.preco_venda,

    p.status

FROM RetailAnalytics.dbo.Produto p

INNER JOIN RetailAnalytics.dbo.Categoria c
    ON p.id_categoria = c.id_categoria

INNER JOIN RetailAnalytics.dbo.Fornecedor f
    ON p.id_fornecedor = f.id_fornecedor;
GO

INSERT INTO DimLoja
(
    id_loja_nk,
    nome_loja,
    tipo_loja,
    cidade,
    estado
)

SELECT

    id_loja,

    nome_loja,

    tipo_loja,

    cidade,

    estado

FROM RetailAnalytics.dbo.Loja;
GO

INSERT INTO DimFuncionario
(
    id_funcionario_nk,
    nome,
    cargo,
    salario,
    status,
    nome_loja
)

SELECT

    f.id_funcionario,

    f.nome,

    f.cargo,

    f.salario,

    f.status,

    l.nome_loja

FROM RetailAnalytics.dbo.Funcionario f

INNER JOIN RetailAnalytics.dbo.Loja l
    ON f.id_loja = l.id_loja;
GO

USE RetailAnalyticsDW;
GO

