{{ 
    config(
        materialized='ephemeral'
    ) 
}}

with bookings AS
(
    SELECT
        booking_id,
        booking_date,
        booking_status,
        created_at
    FROM 
        {{ ref('obt') }}
)

SELECT *
FROM bookings