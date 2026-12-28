DESCRIBE olist_orders_dataset;

SELECT COUNT(*) 
FROM olist_orders_dataset;

USE olist_db;

LOAD DATA LOCAL INFILE 'C:/DATA/POWER BI/Data/olist_customers_dataset.csv'
INTO TABLE olist_customers_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


LOAD DATA LOCAL INFILE 'C:/DATA/POWER BI/Data/olist_geolocation_dataset.csv'
INTO TABLE olist_geolocation_dataset
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;