USE sap_sales;

CREATE OR REPLACE VIEW sales AS
SELECT h.mandt AS client, h.vbeln AS order_no, i.posnr AS item_no,
       h.erdat AS order_date, h.waerk AS currency,
       c.name1 AS customer, c.land1 AS country,
       t.maktx AS product, m.matkl AS product_group,
       i.kwmeng AS quantity, i.netwr AS net_value
FROM vbap i
JOIN vbak h ON h.mandt = i.mandt AND h.vbeln = i.vbeln
LEFT JOIN kna1 c ON c.mandt = h.mandt AND c.kunnr = h.kunnr
LEFT JOIN mara m ON m.mandt = i.mandt AND m.matnr = i.matnr
LEFT JOIN makt t ON t.mandt = i.mandt AND t.matnr = i.matnr
WHERE h.auart IN ('OR', 'TA');

SELECT COUNT(*) AS total_rows FROM sales;