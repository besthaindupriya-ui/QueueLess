USE queueless;
CREATE TABLE locations (location_id INT PRIMARY KEY AUTO_INCREMENT,location_name VARCHAR(100) NOT NULL,city VARCHAR(50) NOT NULL,location_type VARCHAR(50) NOT NULL);
describe locations;
CREATE TABLE services (service_id INT PRIMARY KEY AUTO_INCREMENT,service_name VARCHAR(100) NOT NULL,location_id INT NOT NULL,FOREIGN KEY (location_id)REFERENCES locations(location_id));
CREATE TABLE customers (customer_id INT PRIMARY KEY AUTO_INCREMENT,customer_name VARCHAR(100) NOT NULL,phone VARCHAR(15) UNIQUE);
DESCRIBE customers;
CREATE TABLE visits (
    visit_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    service_id INT NOT NULL,
    arrival_time DATETIME NOT NULL,
    service_start DATETIME,
    service_end DATETIME,
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id),
    FOREIGN KEY (service_id)
    REFERENCES services(service_id)
);
DESCRIBE visits;
SHOW TABLES;