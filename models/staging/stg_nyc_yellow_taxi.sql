{{ config(materialized='view') }}

-- ==============================================================================
-- STAGING MODEL: stg_nyc_yellow_taxi
-- Vrstva: Staging (Číselník zón)
-- ==============================================================================

WITH source_data AS (
    SELECT * FROM {{ source('raw', 'nyc_yellow_taxi') }}
)

SELECT 
    VendorID                            AS vendor_id,

    toDate(tpep_pickup_datetime)        AS datum_jizdy,
    toDateTime(tpep_pickup_datetime)    AS pickup_cas,
    toDateTime(tpep_dropoff_datetime)   AS dropoff_cas,

    dateDiff('minute', 
                toDateTime(tpep_pickup_datetime),
                toDateTime(tpep_dropoff_datetime)) AS doba_jizdy_min,

    PULocationID                        AS pickup_location_id,
    DOLocationID                        AS dropoff_location_id,
    
    coalesce(passanger_count, 1)        AS pocet_pasazeru,

    trip_distance                       AS vzdalenost_mil,
    payment_type                         AS platebni_metoda_kod,

    CASE payment_type
        WHEN 1 THEN 'Karta'
        WHEN 2 THEN 'Hotovost'
        WHEN 3 THEN 'Bez poplatku'
        WHEN 4 THEN 'Spor'
        ELSE 'Jiné'
    END


FROM source_data
