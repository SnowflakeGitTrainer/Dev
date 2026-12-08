{{ config(materialized='table') }}

SELECT *
FROM {{ source('source_table_name', 'PHARMA_JSON_STAGE') }}