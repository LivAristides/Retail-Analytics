/*=========================================================
    CARGA DA TABELA FatoVendas
=========================================================*/

INSERT INTO FatoVendas
(
    id_tempo_sk,
    id_cliente_sk,
    id_produto_sk,
    id_funcionario_sk,
    id_loja_sk,
    quantidade,
    valor_unitario,
    desconto,
    valor_total,
    lucro
)

SELECT

    dt.id_tempo_sk,

    dc.id_cliente_sk,

    dp.id_produto_sk,

    df.id_funcionario_sk,

    dl.id_loja_sk,

    ip.quantidade,

    ip.valor_unitario,

    ip.desconto,

    (ip.quantidade * ip.valor_unitario) - ip.desconto AS valor_total,

    ((ip.valor_unitario - p.custo) * ip.quantidade) - ip.desconto AS lucro

FROM RetailAnalytics.dbo.Pedido ped

INNER JOIN RetailAnalytics.dbo.Item_Pedido ip
    ON ped.id_pedido = ip.id_pedido

INNER JOIN RetailAnalytics.dbo.Produto p
    ON ip.id_produto = p.id_produto

INNER JOIN DimTempo dt
    ON ped.data_pedido = dt.data_completa

INNER JOIN DimCliente dc
    ON ped.id_cliente = dc.id_cliente_nk

INNER JOIN DimProduto dp
    ON ip.id_produto = dp.id_produto_nk

INNER JOIN DimFuncionario df
    ON ped.id_funcionario = df.id_funcionario_nk

INNER JOIN DimLoja dl
    ON ped.id_loja = dl.id_loja_nk;
GO