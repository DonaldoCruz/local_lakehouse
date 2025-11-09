{{
    config(
        materialized='table'
    )
}}

SELECT 
    DATE(pickup_datetime) as trip_date,
    v.vendor_name,
    COUNT(*) as total_trips,
    SUM(passenger_count) as total_passengers,
    ROUND(SUM(trip_distance), 2) as total_miles,
    ROUND(SUM(fare_amount), 2) as total_fares,
    ROUND(SUM(tip_amount), 2) as total_tips,
    ROUND(SUM(total_amount), 2) as total_revenue,
    ROUND(AVG(total_amount), 2) as avg_revenue_per_trip
FROM {{ ref('taxi_sample') }} t
JOIN {{ ref('vendors') }} v ON t.vendor_id = v.vendor_id
GROUP BY DATE(pickup_datetime), v.vendor_name
ORDER BY trip_date, vendor_name

