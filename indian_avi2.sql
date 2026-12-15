-- 1. Don't flush the log to disk on every commit (the biggest gain)
SET GLOBAL innodb_flush_log_at_trx_commit = 0;
SET GLOBAL sync_binlog = 0;

-- 2. Bigger buffer pool (adjust to your RAM; keep it under ~50-60% of it)
SET GLOBAL innodb_buffer_pool_size = 2*1024*1024*1024;

-- 3. Larger redo log so InnoDB isn't constantly checkpointing (MySQL 8.0.30+)
SET GLOBAL innodb_redo_log_capacity = 2*1024*1024*1024;

-- 4. Skip the doublewrite buffer (MySQL 8.0.30+; only for the duration of this import)
SET GLOBAL innodb_doublewrite = OFF;
SELECT @@innodb_flush_log_at_trx_commit, @@sync_binlog;

CREATE DATABASE IF NOT EXISTS mydb;
USE indian_aviation;

SET GLOBAL local_infile = 1;

-- report_card-- 
ALTER TABLE report_card MODIFY period VARCHAR(50);  -- make the column bigger
TRUNCATE TABLE report_card;                         -- empty the table to avoid duplicates

LOAD DATA LOCAL INFILE 'D:/project sql datass/aviation-data-main/data/dgca/report-card.csv'
INTO TABLE report_card
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(id, period, section, measure, airline, airport, category, printed,
 @value1, unit, issue, issue_revision, first_issue, note)
SET value1 = NULLIF(NULLIF(TRIM(@value1), ''), 'null');
  
SET GLOBAL local_infile = 1;
SHOW VARIABLES LIKE 'local_infile';   -- should show ON
USE indian_aviation;


-- table operating stats-- 
LOAD DATA LOCAL INFILE 'D:/project sql datass/aviation-data-main/data/dgca/operating-stats.csv'
INTO TABLE operating_stats
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(airline, printed_name, service, sector, month,
 @c1, @c2, @c3, @c4, @c5, @c6, @c7, @c8, @c9, @c10,
 @c11, @c12, @c13, @c14, @c15, @c16, @c17, @prov, @rev)
SET
  departures = NULLIF(TRIM(@c1),''),
  hours_flown = NULLIF(TRIM(@c2),''),
  km_flown_thousand = NULLIF(TRIM(@c3),''),
  passengers = NULLIF(TRIM(@c4),''),
  passenger_km_thousand = NULLIF(TRIM(@c5),''),
  seat_km_thousand = NULLIF(TRIM(@c6),''),
  passenger_load_factor_pct = NULLIF(TRIM(@c7),''),
  freight_tonnes = NULLIF(TRIM(@c8),''),
  mail_tonnes = NULLIF(TRIM(@c9),''),
  cargo_tonnes = NULLIF(TRIM(@c10),''),
  passenger_tonne_km_thousand = NULLIF(TRIM(@c11),''),
  freight_tonne_km_thousand = NULLIF(TRIM(@c12),''),
  mail_tonne_km_thousand = NULLIF(TRIM(@c13),''),
  tonne_km_thousand = NULLIF(TRIM(@c14),''),
  available_tonne_km_thousand = NULLIF(TRIM(@c15),''),
  weight_load_factor_pct = NULLIF(TRIM(@c16),''),
  cargo_operators_tonnes = NULLIF(TRIM(@c17),''),
  provisional = (TRIM(@prov) = 'TRUE'),
  revised = (TRIM(@rev) = 'TRUE');

SHOW WARNINGS;

-- airport traffic-- 
LOAD DATA LOCAL INFILE 'D:/project sql datass/aviation-data-main/data/aai/airport-traffic-monthly.csv'
INTO TABLE airport_traffic
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(airport, month1, @months, aai_names, aai_groups,
 @c1, @c2, @c3, @c4, @c5, @c6, @c7, @c8, @c9, @c10, @c11, @c12)
SET
  months = STR_TO_DATE(CONCAT(NULLIF(TRIM(month1),''), '-01'), '%Y-%m-%d'),
  movements_international = NULLIF(TRIM(@c1),''),
  movements_domestic = NULLIF(TRIM(@c2),''),
  movements_transit = NULLIF(TRIM(@c3),''),
  movements_total = NULLIF(TRIM(@c4),''),
  passengers_international = NULLIF(TRIM(@c5),''),
  passengers_domestic = NULLIF(TRIM(@c6),''),
  passengers_transit = NULLIF(TRIM(@c7),''),
  passengers_total = NULLIF(TRIM(@c8),''),
  freight_international_tonnes = NULLIF(TRIM(@c9),''),
  freight_domestic_tonnes = NULLIF(TRIM(@c10),''),
  freight_transit_tonnes = NULLIF(TRIM(@c11),''),
  freight_total_tonnes = NULLIF(TRIM(@c12),'');

SHOW WARNINGS;

-- states_traffic_monthly-- 
LOAD DATA LOCAL INFILE 'D:/project sql datass/aviation-data-main/data/aai/state-traffic-monthly.csv'
INTO TABLE state_traffic_monthly
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(month, period, state, aai_name,
 @c1, @c2, @c3, @c4, @c5, @c6, @c7, @c8, @c9)
SET
  movements_international = NULLIF(TRIM(@c1),''),
  movements_domestic = NULLIF(TRIM(@c2),''),
  movements_total = NULLIF(TRIM(@c3),''),
  passengers_international = NULLIF(TRIM(@c4),''),
  passengers_domestic = NULLIF(TRIM(@c5),''),
  passengers_total = NULLIF(TRIM(@c6),''),
  freight_international_tonnes = NULLIF(TRIM(@c7),''),
  freight_domestic_tonnes = NULLIF(TRIM(@c8),''),
  freight_total_tonnes = NULLIF(TRIM(@c9),'');

SHOW WARNINGS;

-- region monthly-- 
LOAD DATA LOCAL INFILE 'D:/project sql datass/aviation-data-main/data/aai/region-monthly.csv'
INTO TABLE region_monthly
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(month, measure, segment, @region, @c1, @c2, @c3, @c4)
SET
  region = TRIM(@region),
  metric_value = NULLIF(NULLIF(TRIM(@c1),''),'null'),
  previous_year_value = NULLIF(NULLIF(TRIM(@c2),''),'null'),
  year_to_date = NULLIF(NULLIF(TRIM(@c3),''),'null'),
  previous_year_to_date = NULLIF(NULLIF(TRIM(@c4),''),'null');

SHOW WARNINGS;

-- category monthly-- 
LOAD DATA LOCAL INFILE 'D:/project sql datass/aviation-data-main/data/aai/category-monthly.csv'
INTO TABLE category_monthly
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(month, measure, segment, @category, @c1, @c2, @c3, @c4, @c5)
SET
  category = TRIM(@category),
  airports = NULLIF(NULLIF(TRIM(@c1),''),'null'),
  metric_value = NULLIF(NULLIF(TRIM(@c2),''),'null'),
  previous_year_value = NULLIF(NULLIF(TRIM(@c3),''),'null'),
  year_to_date = NULLIF(NULLIF(TRIM(@c4),''),'null'),
  previous_year_to_date = NULLIF(NULLIF(TRIM(@c5),''),'null');

SHOW WARNINGS;
-- routes domestic-- 
LOAD DATA LOCAL INFILE 'D:/project sql datass/aviation-data-main/data/dgca/routes-domestic.csv'
INTO TABLE routes_domestic
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(id, month, city1, city2, city1_code, city2_code,
 @c1, @c2, @c3, @c4, @c5, @c6, @airline, @note)
SET
  passengers_to_city2 = NULLIF(NULLIF(TRIM(@c1),''),'null'),
  passengers_from_city2 = NULLIF(NULLIF(TRIM(@c2),''),'null'),
  freight_to_city2_tonnes = NULLIF(NULLIF(TRIM(@c3),''),'null'),
  freight_from_city2_tonnes = NULLIF(NULLIF(TRIM(@c4),''),'null'),
  mail_to_city2_tonnes = NULLIF(NULLIF(TRIM(@c5),''),'null'),
  mail_from_city2_tonnes = NULLIF(NULLIF(TRIM(@c6),''),'null'),
  airline_without_city_pairs = NULLIF(TRIM(@airline),''),
  note = NULLIF(TRIM(@note),'');

SHOW WARNINGS;
-- turn off -- 
SET GLOBAL local_infile = 0;
SHOW VARIABLES LIKE 'local_infile';   -- should show OFF