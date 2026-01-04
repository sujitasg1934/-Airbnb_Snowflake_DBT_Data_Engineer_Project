{{ 
    config(
        materialized='incremental',
        unique_key='host_id'
    ) 
}}

SELECT
    host_id,
    replace(host_name, ' ', '_') AS host_name,
    host_since,
    is_superhost,
    response_rate,
    case
    when response_rate > 95 then 'Very Good'
    when response_rate between 80 and 95 then 'Good'
    when response_rate between 60 and 80 then 'Fair'
    else 'Poor'
    end as response_rate_quality,
    created_at
FROM {{ ref('bronze_hosts') }}
