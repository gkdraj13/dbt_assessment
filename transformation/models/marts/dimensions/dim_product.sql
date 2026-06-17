{{ config(
    materialized='table',
    tags=['dimension']
) }}

with products as (

    select *
    from {{ ref('stg_salesforce__product_2') }}

)

select

    product_id,
    name,
    productcode,
    family,
    type,
    productclass,
    isactive,
    createddate

from products