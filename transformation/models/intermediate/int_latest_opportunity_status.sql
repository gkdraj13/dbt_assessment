{{ config(
    materialized='table'
) }}

with ranked as (

    select

        *,

        row_number() over (

            partition by opportunityid
            order by createddate desc

        ) as rn

    from {{ ref('stg_salesforce__opportunity_history') }}

)

select *
from ranked
where rn = 1