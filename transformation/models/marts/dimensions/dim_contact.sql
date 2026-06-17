{{ config(
    materialized='table',
    tags=['dimension']
) }}

with contacts as (

    select *
    from {{ ref('stg_salesforce__contact') }}

)

select

    contact_id,
    accountid as account_id,
    firstname,
    lastname,
    email,
    phone,
    title,
    department,
    leadsource,
    createddate

from contacts