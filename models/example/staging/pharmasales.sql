{{ config(materialized='table') }}

WITH tb1 as(
    SELECT
    SALE_ID,
    SALE_DATE,
    PRODUCT_ID,
    PRODUCT_NAME,
    THERAPEUTIC_AREA,
    DOSAGE_FORM,
    QUANTITY,
    UNIT_PRICE,
    GROSS_SALES,
    DISCOUNT_PCT,
    NET_SALES,
    CURRENCY,
    CUSTOMER_ID,
    CUSTOMER_TYPE,
    SALES_CHANNEL,
    REGION,
    STATE,
    SALES_REP_ID,
    BATCH_NUMBER,
    PAYMENT_METHOD,
    IS_RETURN,
    LOAD_TIMESTAMP
FROM {{source('source_table_name','PHARMA_CSV_STAGE')}})
select * from tb1