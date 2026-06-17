{{ config(
    materialized='table',
    tags=['dimension']
) }}

with campaigns as (

    select *
    from {{ ref('stg_salesforce__campaign') }}

)

select

    campaign_id,
    name,
    type,
    status,
    startdate,
    enddate,
    expectedrevenue,
    budgetedcost,
    actualcost,
    isactive

from campaigns