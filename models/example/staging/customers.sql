{{ config(materialized='table') }}

WITH tb1 as(
    select
    id ,
    first_name,
    last_name
    from {{source('source_table_name','PHARMA_CSV_STAGE')}})
select * from tb1