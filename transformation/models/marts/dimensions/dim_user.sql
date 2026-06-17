{{ config(
    materialized='table',
    tags=['dimension']
) }}

with users as (

    select *
    from {{ ref('stg_salesforce__user') }}

),

roles as (

    select *
    from {{ ref('stg_salesforce__user_role') }}

)

select

    u.user_id,

    u.firstname,
    u.lastname,
    u.email,
    u.department,
    u.title,
    u.usertype,
    u.isactive,

    r.name as role_name,

    u.createddate

from users u

left join roles r
    on u.userroleid = r.user_role_id