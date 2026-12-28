USE queueless;

SELECT
    visit_id,
    customer_id,
    arrival_time,
    service_start,
    TIMESTAMPDIFF(
        MINUTE,
        arrival_time,
        service_start
    ) AS waiting_time_minutes
FROM visits;

SELECT
    visit_id,
    customer_id,
    service_start,
    service_end,
    TIMESTAMPDIFF(
        MINUTE,
        service_start,
        service_end
    ) AS service_duration_minutes
FROM visits;

SELECT
    visit_id,
    customer_id,
    arrival_time,
    service_start,
    service_end,
    TIMESTAMPDIFF(
        MINUTE,
        arrival_time,
        service_end
    ) AS total_time_minutes
FROM visits;

SELECT
    visit_id,
    TIMESTAMPDIFF(MINUTE, arrival_time, service_start)
        AS waiting_time_minutes,
    TIMESTAMPDIFF(MINUTE, service_start, service_end)
        AS service_duration_minutes,
    TIMESTAMPDIFF(MINUTE, arrival_time, service_end)
        AS total_time_minutes
FROM visits;

SELECT COUNT(*) AS total_visits
FROM visits;

SELECT AVG(
        TIMESTAMPDIFF(MINUTE, arrival_time, service_start)
    ) AS average_waiting_minutes
FROM visits;

SELECT MAX(
        TIMESTAMPDIFF(MINUTE, arrival_time, service_start)
    ) AS longest_waiting_minutes
FROM visits;

SELECT MIN(
        TIMESTAMPDIFF(MINUTE, arrival_time, service_start)
    ) AS shortest_waiting_minutes
FROM visits;

SELECT SUM(
        TIMESTAMPDIFF(MINUTE, arrival_time, service_start)
    ) AS total_waiting_minutes
FROM visits;

SELECT locations.location_name,
    COUNT(visits.visit_id) AS total_visits,
    AVG(
        TIMESTAMPDIFF(
            MINUTE,
            visits.arrival_time,
            visits.service_start
        )
    ) AS average_waiting_minutes
FROM visits
INNER JOIN services
    ON visits.service_id = services.service_id
INNER JOIN locations
    ON services.location_id = locations.location_id
GROUP BY locations.location_name;

SELECT locations.location_name,
    COUNT(visits.visit_id) AS total_visits
FROM visits
INNER JOIN services
    ON visits.service_id = services.service_id
INNER JOIN locations
    ON services.location_id = locations.location_id
GROUP BY locations.location_name
ORDER BY total_visits DESC;

SELECT services.service_name,
    COUNT(visits.visit_id) AS total_visits
FROM visits
INNER JOIN services
    ON visits.service_id = services.service_id
GROUP BY services.service_name
ORDER BY total_visits DESC;

SELECT services.service_name,
    COUNT(visits.visit_id) AS total_visits
FROM visits
INNER JOIN services
    ON visits.service_id = services.service_id
GROUP BY services.service_name
HAVING COUNT(visits.visit_id) > 1
ORDER BY total_visits DESC;

SELECT services.service_name,
    AVG(
        TIMESTAMPDIFF(
            MINUTE,
            visits.arrival_time,
            visits.service_start
        )
    ) AS average_waiting_minutes
FROM visits
INNER JOIN services
    ON visits.service_id = services.service_id
GROUP BY services.service_name
ORDER BY average_waiting_minutes DESC;

SELECT HOUR(arrival_time) AS arrival_hour,
    COUNT(*) AS total_visits
FROM visits
GROUP BY HOUR(arrival_time)
ORDER BY total_visits DESC;

SELECT HOUR(arrival_time) AS arrival_hour,
    COUNT(*) AS total_visits
FROM visits
GROUP BY HOUR(arrival_time)
ORDER BY total_visits ASC;

SELECT locations.location_name,
    COUNT(feedback.feedback_id) AS total_feedback,
    AVG(feedback.rating) AS average_rating
FROM feedback
INNER JOIN visits
    ON feedback.visit_id = visits.visit_id
INNER JOIN services
    ON visits.service_id = services.service_id
INNER JOIN locations
    ON services.location_id = locations.location_id
GROUP BY locations.location_name
ORDER BY average_rating DESC;

SELECT customers.customer_name,
    locations.location_name,
    services.service_name,
    visits.arrival_time,
    TIMESTAMPDIFF(
        MINUTE,
        visits.arrival_time,
        visits.service_start
    ) AS waiting_time_minutes,
    TIMESTAMPDIFF(
        MINUTE,
        visits.service_start,
        visits.service_end
    ) AS service_duration_minutes,
    feedback.rating
FROM visits
INNER JOIN customers
    ON visits.customer_id = customers.customer_id
INNER JOIN services
    ON visits.service_id = services.service_id
INNER JOIN locations
    ON services.location_id = locations.location_id
LEFT JOIN feedback
    ON visits.visit_id = feedback.visit_id
ORDER BY visits.arrival_time;