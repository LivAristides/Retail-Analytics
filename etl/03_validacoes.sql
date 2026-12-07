SELECT COUNT(*) AS OLTP
FROM RetailAnalytics.dbo.Item_Pedido;

SELECT COUNT(*) AS DW
FROM RetailAnalyticsDW.dbo.FatoVendas;
GO

SELECT
    SUM((quantidade * valor_unitario) - desconto) AS Total_OLTP
FROM RetailAnalytics.dbo.Item_Pedido;
GO

SELECT
    SUM(valor_total) AS Total_DW
FROM RetailAnalyticsDW.dbo.FatoVendas;
GO

SELECT
    SUM(quantidade) AS Quantidade_OLTP
FROM RetailAnalytics.dbo.Item_Pedido;

SELECT
    SUM(quantidade) AS Quantidade_DW
FROM RetailAnalyticsDW.dbo.FatoVendas;
GO

SELECT
    SUM(((ip.valor_unitario - p.custo) * ip.quantidade) - ip.desconto) AS Lucro_OLTP
FROM RetailAnalytics.dbo.Item_Pedido ip
INNER JOIN RetailAnalytics.dbo.Produto p
    ON ip.id_produto = p.id_produto;
GO

SELECT
    SUM(lucro) AS Lucro_DW
FROM RetailAnalyticsDW.dbo.FatoVendas;
GO