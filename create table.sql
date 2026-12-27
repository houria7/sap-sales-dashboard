CREATE DATABASE IF NOT EXISTS sap_sales;
USE sap_sales;
DROP TABLE IF EXISTS vbak, vbap, kna1, mara, makt;

CREATE TABLE vbak (mandt VARCHAR(3), vbeln VARCHAR(20), erdat DATE,
  auart VARCHAR(4), waerk VARCHAR(5), kunnr VARCHAR(20), KEY(mandt, vbeln));
CREATE TABLE vbap (mandt VARCHAR(3), vbeln VARCHAR(20), posnr VARCHAR(10),
  matnr VARCHAR(40), kwmeng DECIMAL(18,3), netwr DECIMAL(18,2), KEY(mandt, vbeln));
CREATE TABLE kna1 (mandt VARCHAR(3), kunnr VARCHAR(20), name1 VARCHAR(100),
  land1 VARCHAR(5), ort01 VARCHAR(100), KEY(mandt, kunnr));
CREATE TABLE mara (mandt VARCHAR(3), matnr VARCHAR(40), matkl VARCHAR(20),
  KEY(mandt, matnr));
CREATE TABLE makt (mandt VARCHAR(3), matnr VARCHAR(40), spras VARCHAR(2),
  maktx VARCHAR(100), KEY(mandt, matnr));