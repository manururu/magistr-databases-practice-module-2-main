SELECT *
FROM bookings.airports_data
WHERE city ->> 'ru' = 'Москва'
ORDER BY airport_code;

SELECT *
FROM bookings.airplanes_data
WHERE model ->> 'en' LIKE 'Airbus%'
ORDER BY range, airplane_code;
