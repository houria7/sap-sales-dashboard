USE sap_sales;
SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 'C:/Users/Houria/Downloads/SAP_practice/vbak_clean.csv'
INTO TABLE vbak CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\r\n' IGNORE 1 LINES
(mandt, vbeln, erdat, auart, @skip, waerk, @skip, @skip, kunnr, @skip, @skip);

LOAD DATA LOCAL INFILE 'C:/Users/Houria/Downloads/SAP_practice/vbap_clean.csv'
INTO TABLE vbap CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\r\n' IGNORE 1 LINES
(mandt, vbeln, posnr, matnr, netwr, @skip, kwmeng, @skip, @skip, @skip);

LOAD DATA LOCAL INFILE 'C:/Users/Houria/Downloads/SAP_practice/kna1_clean.csv'
INTO TABLE kna1 CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\r\n' IGNORE 1 LINES
(mandt, kunnr, land1, name1, ort01, @skip, @skip, @skip);

LOAD DATA LOCAL INFILE 'C:/Users/Houria/Downloads/SAP_practice/mara_clean.csv'
INTO TABLE mara CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\r\n' IGNORE 1 LINES
(mandt, matnr, @skip, matkl, @skip, @skip, @skip);

LOAD DATA LOCAL INFILE 'C:/Users/Houria/Downloads/SAP_practice/makt_clean.csv'
INTO TABLE makt CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\r\n' IGNORE 1 LINES;