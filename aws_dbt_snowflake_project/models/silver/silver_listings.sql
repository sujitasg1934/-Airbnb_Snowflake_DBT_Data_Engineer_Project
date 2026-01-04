{{ 
    config(
        materialized='incremental',
        unique_key='listing_id',
        on_schema_change='sync_all_columns'
    ) 
}}

SELECT
    listing_id,
    host_id,
    property_type,
    room_type,
    city,
    country,
    accommodates,
    bedrooms,
    bathrooms,
    price_per_night,
    {{ tag('price_per_night') }} AS price_tag_per_night,
    created_at
FROM {{ ref('bronze_listings') }}
