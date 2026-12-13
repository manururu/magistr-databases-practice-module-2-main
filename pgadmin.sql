SET TIME ZONE 'UTC';

SELECT
    r.route_no,
    r.departure_airport,
    r.arrival_airport,
    a.airport_name ->> 'ru' AS departure_airport_name,
    f.actual_arrival
FROM bookings.routes AS r
JOIN bookings.airports_data AS a ON a.airport_code = r.departure_airport
JOIN bookings.flights AS f ON f.route_no = r.route_no
WHERE f.status = 'Arrived'
ORDER BY f.actual_arrival DESC NULLS LAST
LIMIT 20;
