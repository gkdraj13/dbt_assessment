{{ config(
    materialized='table',
    tags=['dimension']
) }}

with accounts as (

    select *
    from {{ ref('stg_salesforce__account') }}

)

select

    account_id,
    name,
    type,
    industry,
    website,
    phone,
    billingcity,
    billingstate,
    billingcountry,
    annualrevenue,
    numberofemployees,
    ownership,
    rating,
    accountsource,
    createddate

from accounts