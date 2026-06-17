{{ config(
    materialized='table',
    tags=['fact']
) }}

with cases as (

    select *
    from {{ ref('stg_salesforce__case') }}

)

select

    case_id,

    accountid as account_id,

    contactid as contact_id,

    ownerid as user_id,

    productid as product_id,

    status,

    priority,

    type,

    origin,

    isclosed,

    isescalated,

    slaviolation__c,

    createddate,

    closeddate

from cases