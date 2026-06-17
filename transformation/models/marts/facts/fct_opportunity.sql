{{ config(
    materialized='table',
    tags=['fact']
) }}

with opportunities as (

    select *
    from {{ ref('stg_salesforce__opportunity') }}

)

select

    {{ dbt_utils.generate_surrogate_key([
        'opportunity_id'
    ]) }} as opportunity_sk,

    opportunity_id,

    accountid as account_id,

    ownerid as user_id,

    contactid as contact_id,

    campaignid as campaign_id,

    amount,

    probability,

    expectedrevenue,

    totalopportunityquantity,

    closedate,

    stagename,

    forecastcategory,

    isclosed,

    iswon,

    createddate

from opportunities