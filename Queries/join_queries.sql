USE queueless;

SELECT customers.customer_name,services.service_name,visits.arrival_time
FROM customers
INNER JOIN visits
ON customers.customer_id = visits.customer_id
INNER JOIN services
ON visits.service_id = services.service_id;
SELECT customer_id, customer_name FROM customers;
SELECT customer_id, COUNT(*) AS total_visits
FROM visits
GROUP BY customer_id;

SELECT customers.customer_name,locations.location_name,services.service_name
FROM customers
INNER JOIN visits
ON customers.customer_id = visits.customer_id
INNER JOIN services
ON visits.service_id = services.service_id
INNER JOIN locations
ON services.location_id = locations.location_id;
SELECT
    visit_id,
    customer_id,
    service_id,
    arrival_time
FROM visits
WHERE customer_id = 1;

SELECT
    customers.customer_name,
    locations.location_name,
    services.service_name,
    visits.arrival_time
FROM customers
INNER JOIN visits
ON customers.customer_id = visits.customer_id
INNER JOIN services
ON visits.service_id = services.service_id
INNER JOIN locations
ON services.location_id = locations.location_id
WHERE locations.location_type = 'Hospital'
ORDER BY customers.customer_name ASC;