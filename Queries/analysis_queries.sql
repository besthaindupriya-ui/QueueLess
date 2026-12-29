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
use queueless;
SELECT AVG(total_visits) AS average_visits
FROM (
    SELECT COUNT(visits.visit_id) AS total_visits
    FROM visits
    INNER JOIN services
        ON visits.service_id = services.service_id
    INNER JOIN locations
        ON services.location_id = locations.location_id
    GROUP BY locations.location_name
) AS location_visits;

SELECT locations.location_name,
       COUNT(visits.visit_id) AS total_visits
FROM visits
INNER JOIN services
    ON visits.service_id = services.service_id
INNER JOIN locations
    ON services.location_id = locations.location_id
GROUP BY locations.location_name
HAVING COUNT(visits.visit_id) > (
    SELECT AVG(total_visits)
    FROM (
        SELECT COUNT(visits.visit_id) AS total_visits
        FROM visits
        INNER JOIN services
            ON visits.service_id = services.service_id
        INNER JOIN locations
            ON services.location_id = locations.location_id
        GROUP BY locations.location_name
    ) AS location_visits
);
SELECT customer_name
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM visits
    GROUP BY customer_id
    HAVING COUNT(visit_id) > 1
);
SELECT customers.customer_name,
       visits.visit_id,
       TIMESTAMPDIFF(
           MINUTE,
           visits.arrival_time,
           visits.service_start
       ) AS waiting_time_minutes
FROM visits
INNER JOIN customers
    ON visits.customer_id = customers.customer_id
WHERE TIMESTAMPDIFF(
    MINUTE,
    visits.arrival_time,
    visits.service_start
) = (
    SELECT MAX(
        TIMESTAMPDIFF(
            MINUTE,
            arrival_time,
            service_start
        )
    )
    FROM visits
);

SELECT DISTINCT locations.location_name
FROM visits
INNER JOIN services
    ON visits.service_id = services.service_id
INNER JOIN locations
    ON services.location_id = locations.location_id;
    
SELECT *
FROM customers
LIMIT 3;
SELECT *
FROM customers
ORDER BY customer_id DESC
LIMIT 3;

SELECT customer_name
FROM customers
WHERE customer_name LIKE 'A%';
SELECT customer_name
FROM customers
WHERE customer_name LIKE '%a%';
SELECT visits.visit_id,
       feedback.rating
FROM visits
LEFT JOIN feedback
    ON visits.visit_id = feedback.visit_id
WHERE feedback.rating IS NULL;
SELECT visits.visit_id,
       feedback.rating
FROM visits
INNER JOIN feedback
    ON visits.visit_id = feedback.visit_id
WHERE feedback.rating IS NOT NULL;
SELECT
    visit_id,
    TIMESTAMPDIFF(
        MINUTE,
        arrival_time,
        service_start
    ) AS waiting_time_minutes
FROM visits
WHERE TIMESTAMPDIFF(
    MINUTE,
    arrival_time,
    service_start
) BETWEEN 10 AND 30;
SELECT *
FROM visits
WHERE customer_id IN (1, 2, 3);
SELECT *
FROM visits
WHERE customer_id NOT IN (1, 2, 3);
SELECT
    visit_id,
    TIMESTAMPDIFF(
        MINUTE,
        arrival_time,
        service_start
    ) AS waiting_time_minutes,
    CASE
        WHEN TIMESTAMPDIFF(MINUTE, arrival_time, service_start) <= 10
            THEN 'Short Wait'
        WHEN TIMESTAMPDIFF(MINUTE, arrival_time, service_start) <= 20
            THEN 'Medium Wait'
        ELSE 'Long Wait'
    END AS waiting_category
FROM visits;
SELECT
    ROUND(
        AVG(
            TIMESTAMPDIFF(
                MINUTE,
                arrival_time,
                service_start
            )
        ), 2
    ) AS average_waiting_minutes
FROM visits;
SELECT
    CONCAT(customer_name, ' - Customer')
        AS customer_label
FROM customers;
SELECT
    customer_name,
    UPPER(customer_name) AS uppercase_name,
    LOWER(customer_name) AS lowercase_name
FROM customers;
SELECT
    customer_name,
    LENGTH(customer_name) AS name_length
FROM customers;
SELECT
    customer_name,
    SUBSTRING(customer_name, 1, 3) AS short_name
FROM customers;
SELECT
    customer_name,
    REPLACE(customer_name, 'a', '@') AS modified_name
FROM customers;
SELECT
    TRIM('   QueueLess   ') AS cleaned_name;
    
    SELECT
    customer_name,
    LEFT(customer_name, 3) AS first_three_letters
FROM customers;
SELECT
    customer_name,
    RIGHT(customer_name, 3) AS last_three_letters
FROM customers;
SELECT
    customer_name,
    REVERSE(customer_name) AS reversed_name
FROM customers;
SELECT
    customer_name,
    LOCATE('a', customer_name) AS character_position
FROM customers;

SELECT NOW() AS current_datetime;
SELECT CURDATE() AS today_date;
SELECT CURTIME() AS today_time;
SELECT
    arrival_time,
    YEAR(arrival_time) AS arrival_year
FROM visits;
SELECT
    arrival_time,
    MONTH(arrival_time) AS arrival_month
FROM visits;
SELECT
    arrival_time,
    DAY(arrival_time) AS arrival_day
FROM visits;
SELECT
    arrival_time,
    HOUR(arrival_time) AS arrival_hour
FROM visits;
SELECT
    arrival_time,
    MINUTE(arrival_time) AS arrival_minute
FROM visits;
SELECT
    visit_id,
    DATEDIFF(service_end, arrival_time) AS days_difference
FROM visits;
SELECT
    arrival_time,
    DATE_FORMAT(arrival_time, '%d-%m-%Y') AS formatted_date
FROM visits;
SELECT
    arrival_time,
    DATE_FORMAT(arrival_time, '%d %M %Y') AS readable_date
FROM visits;
SELECT
    YEAR(arrival_time) AS arrival_year,
    MONTH(arrival_time) AS arrival_month,
    COUNT(*) AS total_visits
FROM visits
GROUP BY
    YEAR(arrival_time),
    MONTH(arrival_time)
ORDER BY
    arrival_year,
    arrival_month;
