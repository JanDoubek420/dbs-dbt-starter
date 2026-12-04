{{ config(
    materialized='table',
    engine='MergeTree()',
    order_by='(location_id)'
) }}