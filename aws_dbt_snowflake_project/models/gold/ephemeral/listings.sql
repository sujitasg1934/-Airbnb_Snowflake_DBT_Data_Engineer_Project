{{ 
    config(
        materialized='ephemeral'
    ) 
}}

with listings AS
(
    SELECT
        listing_id,
        property_type,
        room_type,
        city,
        country,
        price_tag_per_night,
        listing_created_at
    FROM 
        {{ ref('obt') }}
)

SELECT *
FROM listings