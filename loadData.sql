-- CREATE EXTERNAL TABLE
-- repeat again with green
CREATE OR REPLACE EXTERNAL TABLE `dtc-de-course-484509.nytaxi.external_yellow_tripdata`
(
    VendorID INT64,
    tpep_pickup_datetime TIMESTAMP,
    tpep_dropoff_datetime TIMESTAMP,
    passenger_count FLOAT64,
    trip_distance FLOAT64,
    RatecodeID INT64,
    store_and_fwd_flag STRING,
    PULocationID INT64,
    DOLocationID INT64,
    payment_type INT64,
    fare_amount FLOAT64,
    extra FLOAT64,
    mta_tax FLOAT64,
    tip_amount FLOAT64,
    tolls_amount FLOAT64,
    improvement_surcharge FLOAT64,
    total_amount FLOAT64,
    congestion_surcharge FLOAT64
)
OPTIONS (
    format = 'CSV',
    uris = ['gs://de-zoomcamp-week4-jirawut/yellow_tripdata_*.csv.gz'],
    compression = 'GZIP',
    skip_leading_rows = 1,
    allow_quoted_newlines = true
);

CREATE OR REPLACE TABLE `dtc-de-course-484509.nytaxi.yellow_tripdata` AS
SELECT * FROM `dtc-de-course-484509.nytaxi.external_yellow_tripdata`;

SELECT count(*) FROM `dtc-de-course-484509.nytaxi.yellow_tripdata`;

CREATE OR REPLACE EXTERNAL TABLE `dtc-de-course-484509.nytaxi.external_green_tripdata`
(
  VendorID INT64,
  lpep_pickup_datetime TIMESTAMP,
  lpep_dropoff_datetime TIMESTAMP,
  store_and_fwd_flag STRING,
  RatecodeID INT64,
  PULocationID INT64,
  DOLocationID INT64,
  passenger_count INT64,
  trip_distance FLOAT64,
  fare_amount FLOAT64,
  extra FLOAT64,
  mta_tax FLOAT64,
  tip_amount FLOAT64,
  tolls_amount FLOAT64,
  ehail_fee FLOAT64, -- คอลัมน์ที่มักจะเพิ่มมา
  improvement_surcharge FLOAT64,
  total_amount FLOAT64,
  payment_type INT64,
  trip_type INT64,    -- คอลัมน์ที่มักจะเพิ่มมา
  congestion_surcharge FLOAT64 -- คอลัมน์ที่มักจะเพิ่มมา
)
OPTIONS (
    format = 'CSV',
    uris = ['gs://de-zoomcamp-week4-jirawut/green_tripdata_*.csv.gz'],
    compression = 'GZIP',
    skip_leading_rows = 1,
    allow_quoted_newlines = true
);