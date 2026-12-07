CREATE VIEW vwVendas AS

SELECT

    dt.data_completa,

    dt.nome_mes,

    dt.ano,

    dc.nome,

    dp.nome_produto,

    dl.nome_loja,

    df.nome AS funcionario,

    fv.quantidade,

    fv.valor_total,

    fv.lucro

FROM FatoVendas fv

INNER JOIN DimTempo dt
    ON fv.id_tempo_sk = dt.id_tempo_sk

INNER JOIN DimCliente dc
    ON fv.id_cliente_sk = dc.id_cliente_sk

INNER JOIN DimProduto dp
    ON fv.id_produto_sk = dp.id_produto_sk

INNER JOIN DimLoja dl
    ON fv.id_loja_sk = dl.id_loja_sk

INNER JOIN DimFuncionario df
    ON fv.id_funcionario_sk = df.id_funcionario_sk;
GO