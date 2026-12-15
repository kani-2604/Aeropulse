create database indian_aviation;
use indian_aviation;
-- table 1 airport traffic monthly--
CREATE TABLE airport_traffic (
  airport VARCHAR(20),
  month1 VARCHAR(20),
  months DATE,
  aai_names VARCHAR(150),
  aai_groups VARCHAR(150),
  movements_international DECIMAL(18,4),
  movements_domestic DECIMAL(18,4),
  movements_transit DECIMAL(18,4),
  movements_total DECIMAL(18,4),
  passengers_international DECIMAL(18,4),
  passengers_domestic DECIMAL(18,4),
  passengers_transit DECIMAL(18,4),
  passengers_total DECIMAL(18,4),
  freight_international_tonnes DECIMAL(18,4),
  freight_domestic_tonnes DECIMAL(18,4),
  freight_transit_tonnes DECIMAL(18,4),
  freight_total_tonnes DECIMAL(18,4)
);
select  count(*) from airport_traffic;
drop table airport_traffic;

-- table 2 report_card
CREATE TABLE report_card (
  id VARCHAR(255),
  period varchar(20),
  section VARCHAR(100),
  measure VARCHAR(100),
  airline VARCHAR(100),
  airport VARCHAR(100),
  category VARCHAR(100),
  printed VARCHAR(100),
  value1 DECIMAL(18,4),
  unit VARCHAR(30),
  issue varchar(20),
  issue_revision VARCHAR(30),
  first_issue varchar(20),
  note TEXT
);
select *from report_card;

-- table 3 operating stats
CREATE TABLE operating_stats (
  airline VARCHAR(100),
  printed_name VARCHAR(150),
  service VARCHAR(50),
  sector VARCHAR(50),
  month VARCHAR(50),
  departures DECIMAL(20,8),
  hours_flown DECIMAL(20,8),
  km_flown_thousand DECIMAL(20,8),
  passengers DECIMAL(20,8),
  passenger_km_thousand DECIMAL(20,8),
  seat_km_thousand DECIMAL(20,8),
  passenger_load_factor_pct DECIMAL(20,8),
  freight_tonnes DECIMAL(20,8),
  mail_tonnes DECIMAL(20,8),
  cargo_tonnes DECIMAL(20,8),
  passenger_tonne_km_thousand DECIMAL(20,8),
  freight_tonne_km_thousand DECIMAL(20,8),
  mail_tonne_km_thousand DECIMAL(20,8),
  tonne_km_thousand DECIMAL(20,8),
  available_tonne_km_thousand DECIMAL(20,8),
  weight_load_factor_pct DECIMAL(20,8),
  cargo_operators_tonnes DECIMAL(20,8),
  provisional BOOLEAN,
  revised BOOLEAN
);
select count(*) from operating_stats;


-- table 4
CREATE TABLE routes_domestic (
  id VARCHAR(255),
  month VARCHAR(20),
  city1 VARCHAR(100),
  city2 VARCHAR(100),
  city1_code VARCHAR(10),
  city2_code VARCHAR(10),
  passengers_to_city2 DECIMAL(18,4),
  passengers_from_city2 DECIMAL(18,4),
  freight_to_city2_tonnes DECIMAL(18,4),
  freight_from_city2_tonnes DECIMAL(18,4),
  mail_to_city2_tonnes DECIMAL(18,4),
  mail_from_city2_tonnes DECIMAL(18,4),
  airline_without_city_pairs TEXT,
  note TEXT
);
select count(*) from routes_domestic;

-- table 5 state traffic monthly
CREATE TABLE state_traffic_monthly (
  month VARCHAR(20),
  period VARCHAR(20),
  state VARCHAR(100),
  aai_name VARCHAR(150),
  movements_international DECIMAL(18,4),
  movements_domestic DECIMAL(18,4),
  movements_total DECIMAL(18,4),
  passengers_international DECIMAL(18,4),
  passengers_domestic DECIMAL(18,4),
  passengers_total DECIMAL(18,4),
  freight_international_tonnes DECIMAL(18,4),
  freight_domestic_tonnes DECIMAL(18,4),
  freight_total_tonnes DECIMAL(18,4)
);
select count(*) from state_traffic_monthly;

-- table 6 region_monthly
CREATE TABLE region_monthly (
  month VARCHAR(20),
  measure VARCHAR(50),
  segment VARCHAR(50),
  region VARCHAR(50),
  metric_value DECIMAL(18,4),
  previous_year_value DECIMAL(18,4),
  year_to_date DECIMAL(18,4),
  previous_year_to_date DECIMAL(18,4)
);
select count(*) from region_monthly;

-- table 7 category monthly
CREATE TABLE category_monthly (
  month VARCHAR(20),
  measure VARCHAR(50),
  segment VARCHAR(50),
  category VARCHAR(100),
  airports INT,
  metric_value DECIMAL(18,4),
  previous_year_value DECIMAL(18,4),
  year_to_date DECIMAL(18,4),
  previous_year_to_date DECIMAL(18,4)
);
select count(*) from category_monthly;

show tables;
describe operating_stats;
describe category_monthly;
describe region_monthly;
describe report_card;
describe routes_domestic;
describe state_traffic_monthly;
describe airport_traffic;


select * from airport_traffic;
drop table report_card;
SHOW CREATE TABLE report_card;
SELECT COUNT(*) FROM report_card;

SELECT table_schema, table_name
FROM information_schema.tables
WHERE table_name = 'report_card';

select * from report_card;
show tables;

USE indian_aviation;
SHOW TABLES;

SELECT 'report_card' AS table_name, COUNT(*) AS total_rows FROM report_card
UNION ALL SELECT 'operating_stats', COUNT(*) FROM operating_stats
UNION ALL SELECT 'airport_traffic', COUNT(*) FROM airport_traffic
UNION ALL SELECT 'state_traffic_monthly', COUNT(*) FROM state_traffic_monthly
UNION ALL SELECT 'region_monthly', COUNT(*) FROM region_monthly
UNION ALL SELECT 'category_monthly', COUNT(*) FROM category_monthly
UNION ALL SELECT 'routes_domestic', COUNT(*) FROM routes_domestic;


-- check duplicates-- 
SELECT 'operating_stats' as table_name,
COUNT(*)  -COUNT(DISTINCT airline, month, service, sector)
from operating_stats
union all
select 'airport_traffic',
count(*) -count(distinct airport,months) 
from airport_traffic
union all
select 'routes_domestic',
 count(*) -count(distinct month, city1_code, city2_code) 
from routes_domestic
union all
select 'state_traffic_monthly',
count(*) -count(distinct month, state)
from state_traffic_monthly
union all
select 'report_card' as table_name,
count(*) -count(distinct id)
from report_card
union all
select 'region_monthly',
count(*) - count(distinct month, measure, segment, region)
from region_monthly
union all
select 'category_monthly',
count(*)-count(distinct month, measure, segment, category)
from category_monthly;

-- duplicate investigation-- 
select month,
city1_code,
city2_code,
count(*) as duplicate_count
from routes_domestic
group by month, city1_code, city2_code
having count(*)>1
order by duplicate_count desc;

select state,
month, 
count(*) as duplicate_count,
count(distinct aai_name) as unique_airport
from state_traffic_monthly
group by state, month
having count(*)>1
order by duplicate_count desc
limit 20;

SELECT *
FROM state_traffic_monthly
WHERE state = 'andaman-and-nicobar-islands'
  AND month = '2024-05';

SELECT *
FROM routes_domestic
WHERE month = '2015-09'
  AND city1_code = 'BLR'
  AND city2_code = 'COK';  
  
SELECT state, month, period, COUNT(*) AS records
FROM state_traffic_monthly
GROUP BY state, month, period
HAVING COUNT(*) > 1;
SELECT id, COUNT(*) AS records
FROM routes_domestic
GROUP BY id
HAVING COUNT(*) > 1;

-- check for null values-- 
SELECT COUNT(*) AS null_records
FROM state_traffic_monthly
WHERE state IS NULL
   OR month IS NULL
   OR period IS NULL;
   
select count(*) as null_rec
from routes_domestic
where id is null;

select count(*) as null_rec
from operating_stats
where airline is null
	or printed_name is null
    or service is null
    or sector is null
    or month is null;
    
select count(*) as null_rec
from airport_traffic
where airport is null 
	or months is null;
    
select count(*) as null_rec
from category_monthly
where month is null
	or measure is null
    or segment is null
    or category is null;

select count(*) as null_rec
from region_monthly
where month is null
	or measure is null
    or segment is null
    or region is null;
    
-- adding primary key-- 
ALTER TABLE operating_stats
ADD PRIMARY KEY (airline, printed_name, service, sector, month);

alter table airport_traffic
add primary key(airport, months);

alter table routes_domestic
add primary key(id);
   
alter table state_traffic_monthly
add primary key(state, month, period);

alter table category_monthly
add primary key(month, measure, segment,category);

alter table region_monthly
add primary key(month, measure, segment, region);

alter table report_card
add primary key(id);

-- check primary key-- 
show index from airport_traffic;
show index from operating_stats;
show index from state_traffic_monthly;
show index from region_monthly;
show index from category_monthly;
SHOW INDEX FROM routes_domestic;
SHOW INDEX FROM report_card;

-- to find common columns-- 
select table_name, column_name, data_type
from information_schema.columns
where table_schema='indian_aviation'
order by table_name, ordinal_position;

select distinct airline
from operating_stats
where airline is not null
order by airline;

select distinct airline
from report_card
where airline is not null
order by airline;

select distinct airport from airport_traffic;
select distinct airport from report_card;

SELECT DISTINCT aai_name
FROM state_traffic_monthly
ORDER BY aai_name;

-- finding missing values-- 
SELECT
    COUNT(*) AS total_records,
    SUM(airline IS NULL) AS missing_airline,
    SUM(month IS NULL) AS missing_month,
    SUM(passengers IS NULL) AS missing_passengers,
    SUM(freight_tonnes IS NULL) AS missing_freight
FROM operating_stats;

select count(*) as tot_records,
sum(airport is null) as missing_airports,
sum(months is null ) as missing_months
from airport_traffic;

-- data type verification-- 
select table_name, column_name,column_type, is_nullable,column_key
from information_schema.columns
where table_schema=database()
and table_name in (
'airport_traffic',
'operating_stats',
'category_monthly',
'region_monthly',
'report_card',
'routes_domestic',
'state_traffic_monthly')
order by table_name, ordinal_position;

SELECT DISTINCT month
FROM operating_stats
ORDER BY month;
SELECT DISTINCT
    period,
    issue,
    first_issue,
    issue_revision
FROM report_card
LIMIT 30;

SELECT DISTINCT month1, months
FROM airport_traffic
ORDER BY months
LIMIT 30;
-- date and month validation-- 
SELECT
    MIN(month) AS first_month,
    MAX(month) AS last_month,
    COUNT(DISTINCT month) AS total_months
FROM operating_stats;

SELECT 'operating_stats' AS table_name,
       COUNT(*) AS invalid_records
FROM operating_stats
WHERE passengers < 0
   OR departures < 0
   OR hours_flown < 0
   OR passenger_load_factor_pct < 0
   OR passenger_load_factor_pct > 100
UNION ALL
SELECT 'airport_traffic', COUNT(*)
FROM airport_traffic
WHERE movements_total < 0
   OR passengers_total < 0
   OR freight_total_tonnes < 0
UNION ALL
SELECT 'state_traffic_monthly', COUNT(*)
FROM state_traffic_monthly
WHERE movements_total < 0
   OR passengers_total < 0
   OR freight_total_tonnes < 0
UNION ALL
SELECT 'routes_domestic', COUNT(*)
FROM routes_domestic
WHERE passengers_to_city2 < 0
   OR passengers_from_city2 < 0;
   
SELECT DISTINCT airline FROM operating_stats
ORDER BY airline;

SELECT DISTINCT state FROM state_traffic_monthly
ORDER BY state;

SELECT DISTINCT region FROM region_monthly
ORDER BY region;

-- primary key-- 
select table_name,
column_name, 
constraint_name
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = DATABASE()
AND TABLE_NAME IN (
    'category_monthly',
    'airport_traffic',
    'state_traffic_monthly',
    'region_monthly',
    'operating_stats',
    'report_card',
    'routes_domestic'
)
AND CONSTRAINT_NAME = 'PRIMARY'
ORDER BY TABLE_NAME, ORDINAL_POSITION;
-- invalid vallue in operating stats-- 
SELECT *
FROM operating_stats
WHERE passengers < 0
   OR departures < 0
   OR hours_flown < 0
   OR passenger_load_factor_pct < 0
   OR passenger_load_factor_pct > 100;
   
   -- EDA-- 
select count(*) as total_records
from airport_traffic;
   
 select count(*) as total_records
from operating_stats;

select count(*) as total_records
from report_card;

select count(*) as total_records
from region_monthly;

select count(*) as total_records
from routes_domestic;

select count(*) as total_records
from state_traffic_monthly;

select count(*) as total_records
from category_monthly;
  
select count(distinct airline) as total_airlines
from operating_stats;

select count(distinct airport) as total_airport
from airport_traffic;   
 
 -- total state and region -- 
select count(distinct state) as total_states
 from state_traffic_monthly;
select count(distinct region) as total_region
from region_monthly;   

-- how manny unique domestic routes-- 
select count(distinct concat(city1,'-',city2))
as total_route_combinations
from routes_domestic;

-- date range covered-- 
select min(month) as first_month,
max(month) as last_month
from operating_stats;

select min(months)as first_month,
max(months) as last_month
from airport_traffic;
   
-- which unique categories and classification--   
select distinct service
from operating_stats
order by service; 
   
select distinct sector
from operating_stats
order by sector;   
   
select distinct category
from category_monthly
order by category;   

select distinct measure,segment
from region_monthly
order by measure, segment;

-- 2 descriptive analysis-- 
select sum(departures)
from operating_stats;

select sum(hours_flown) as total_hours_flown
from operating_stats;

select sum(km_flown_thousand) as tot_km_flown
from operating_stats;

select sum(passengers) as tot_passenger
from operating_stats;   

-- average operational performance-- 
select round(avg(departures) )as avg_departure,
round(avg(passengers)) as avg_passengers,
round(avg(hours_flown)) as avg_hrs_flown,
round(avg(passenger_load_factor_pct)) as pass_load_factor
from operating_stats;
   
-- min and max operational values-- 
select round(min(passengers),2) as min_passengers,
round(max(passengers),2) as max_passengers,
round(min(departures),2) as min_departure,
round(max(departures),2)as max_departure,
round(min(passenger_load_factor_pct),2) as min_pass_load_fac,
round(max(passenger_load_factor_pct),2) as max_pass_load_fac,
round(min(hours_flown),2) as min_hours_flown,
round(max(hours_flown),2)as max_hours_flown
from operating_stats;
   
 -- total airport traffic--   
select round(sum(passengers_total),2) as passenger_traffic,
round(sum(movements_total),2) as aircraft_movements,
round(sum(freight_total_tonnes),2) as total_freight_handled
from airport_traffic;
   
-- overall domesitc route-- 
select round(sum(passengers_to_city2),2) as tot_pass_to,
round(sum(passengers_from_city2),2) as tot_pass_from,
round(sum(freight_to_city2_tonnes),2)as total_freight_to,
round(sum(freight_from_city2_tonnes),2)as total_freight_from,
round(sum(mail_to_city2_tonnes),2) as total_mail_to,
round(sum(mail_from_city2_tonnes),2) as total_mail_from
from routes_domestic;   
   
-- overall state and region traffic--
select round(sum(passengers_total),2) as total_passengers,
round(sum(movements_total),2) as total_movements,
round(sum(freight_total_tonnes),2) as total_freight
from state_traffic_monthly;   
   
SELECT DISTINCT measure
FROM region_monthly
ORDER BY measure;   

SELECT
    measure,
    segment,
    SUM(metric_value) AS total_value,
    ROUND(AVG(metric_value), 2) AS average_value,
    MIN(metric_value) AS minimum_value,
    MAX(metric_value) AS maximum_value
FROM region_monthly
GROUP BY measure, segment
ORDER BY measure, segment;

-- min,max, avg values across categories-- 
SELECT DISTINCT measure
FROM category_monthly
ORDER BY measure;

SELECT
    measure,
    segment,
    category,
    ROUND(AVG(metric_value), 2) AS average_value,
    MIN(metric_value) AS minimum_value,
    MAX(metric_value) AS maximum_value,
    SUM(metric_value) AS total_value
FROM category_monthly
GROUP BY measure, segment, category
ORDER BY measure, segment, category;

-- category wise analysis-- 
-- which airlines have the highest operational activity-- 
select airline,
round(sum(departures)) as total_departures,
round(sum(passengers)) as total_passengers,
round(sum(hours_flown)) as total_hours_flown
from operating_stats
group by airline
order by total_passengers desc;

-- which aircraft or airport carry the highest passenger and aircraft traffic-- 
select airport, round(sum(passengers_total),2) as total_passengers,
round(sum(movements_total),2) as total_movements,
round(sum(freight_total_tonnes),2) as total_freight
from airport_traffic
group by airport
order by total_passengers desc;

-- which domestic routes have the highest passenger demand-- 
select city1, city2,
round(sum(passengers_to_city2),2) as total_passenger_to,
round(sum(passengers_from_city2),2) as total_passenger_from
from routes_domestic
group by city1, city2
order by sum(passengers_from_city2+passengers_from_city2) desc;

-- which states record the highest aviation traffic-- 
describe state_traffic_monthly;
select state,
round(sum(passengers_total),2) as total_passengers,
round(sum(movements_total),2) as total_movements,
round(sum(freight_total_tonnes),2) as total_freight
from state_traffic_monthly
group by state
order by total_passengers desc;

-- which regions contribute the most to aviation activity-- 
describe region_monthly;
select distinct measure, segment
from region_monthly
order by measure, segment;

select measure, segment, region, 
round(sum(metric_value),2) as total_value
from region_monthly
group by measure, segment, region
order by measure, segment, total_value desc;

-- which categories have the highest avation activity-- 
describe category_monthly;
select measure, segment, category,
round(sum(metric_value),2) as total_value
from category_monthly
group by measure, segment, category
order by measure, segment, total_value desc;

-- how does aviation activity vary across service types and sectors-- 
SELECT service, sector,
round(SUM(departures),2) AS total_departures,
round(SUM(passengers),2) AS total_passengers,
round(SUM(hours_flown),2) AS total_hours_flown
FROM operating_stats
GROUP BY service, sector
ORDER BY total_passengers DESC;

-- time based trend analysis-- 
describe operating_stats;
-- how does airline passenger traffic change over time-- 
select airline, month,
round(sum(passengers),2) as total_passengers
from operating_stats
group by airline, month
order by airline, month;

-- how does total airline operational activity change monthly-- 
select months,
round(sum(passengers_total),2) as total_passengers
from airport_traffic
group by months
order by months;

-- how does airport traffic change yearly-- 
select year(months) as year,
round(sum(passengers_total),2) as total_passengers,
round(sum(movements_total),2) as total_movements,
round(sum(freight_total_tonnes),2) as total_freight
from airport_traffic
group by year(months)
order by year;

-- how does total airline operational activity change yearly-- 
SELECT
LEFT(month, 4) AS year,
round(SUM(departures),2) AS total_departures,
round(SUM(passengers),2) AS total_passengers,
round(SUM(hours_flown),2) AS total_hours_flown
FROM operating_stats
GROUP BY LEFT(month, 4)
ORDER BY year;

-- how does domestic passenger demand change over time-- 
select month, 
round(sum(passengers_to_city2+passengers_from_city2),2) as total_passengers
from routes_domestic
group by month
order by month;

-- how does state wise passenger traffic change over time-- 
describe state_traffic_monthly;
select state, month,
round(sum(passengers_total),2) as total_passengers
from state_traffic_monthly
group by state, month
order by state, month;

-- how does regional aviation activity change over time-- 
describe region_monthly;
SELECT DISTINCT measure, segment
FROM region_monthly
ORDER BY measure, segment;

select month, measure, segment, region, metric_value
from region_monthly
order by measure, segment, region, month;

-- how do aviation categories change over time-- 
select month, measure, segment, category, metric_value
from category_monthly
order by measure, segment, category, month;

-- COMPARATIVE ANALYSIS-- 
-- how do airlines compare in terms of operational performance-- 
select airline,
round(sum(departures),2) as total_departures,
round(sum(passengers),2) as total_passengers,
round(avg(passenger_load_factor_pct),2) as avg_load_factor
from operating_stats
group by airline
order by total_passengers desc;

-- how do airports compare in terms of passenger and freight traffic-- 
select airport,
round(sum(passengers_total),2) as total_passengers,
round(sum(movements_total),2) as total_movements,
round(sum(freight_total_tonnes),2) as total_freight
from airport_traffic
group by airport
order by total_passengers desc;

-- how do domestic routes compare in terms of passenger demand-- 
SELECT
    CONCAT(city1, ' - ', city2) AS route,
    SUM(passengers_to_city2) AS passengers_to,
    SUM(passengers_from_city2) AS passengers_from,
    SUM(passengers_to_city2 + passengers_from_city2) AS total_passengers
FROM routes_domestic
GROUP BY city1, city2
ORDER BY total_passengers DESC;

-- how do states compare in terms of aviation activity-- 
select state, 
round(sum(passengers_total),2) as total_passengers,
round(sum(movements_total),2) as total_movements,
round(sum(freight_total_tonnes),2) as total_freight
from state_traffic_monthly
group by state
order by total_passengers desc;

-- how do regions compare based on aviation performance-- 
SELECT
    measure,
    segment,
    region,
    SUM(metric_value) AS total_value,
    ROUND(AVG(metric_value), 2) AS avg_value
FROM region_monthly
GROUP BY measure, segment, region
ORDER BY measure, segment, total_value DESC;

-- : How do regions compare based on aviation performance?
SELECT
    measure,
    segment,
    region,
    SUM(metric_value) AS total_value,
    ROUND(AVG(metric_value), 2) AS avg_value
FROM region_monthly
GROUP BY measure, segment, region
ORDER BY measure, segment, total_value DESC;

-- How do different aviation categories compare in terms of activity?
SELECT
    measure,
    segment,
    category,
    SUM(metric_value) AS total_value,
    ROUND(AVG(metric_value), 2) AS avg_value
FROM category_monthly
GROUP BY measure, segment, category
ORDER BY measure, segment, total_value DESC;

-- How do airline service types and sectors compare?-- 
SELECT
    service,
    sector,
    SUM(departures) AS total_departures,
    SUM(passengers) AS total_passengers,
    ROUND(AVG(passenger_load_factor_pct), 2) AS avg_load_factor
FROM operating_stats
GROUP BY service, sector
ORDER BY total_passengers DESC;

-- ADVANCE SQL ANALYSIS-- 
-- which are the top 5 airlines based on passenger traffic-- 
select airline, 
round(sum(passengers),2) as total_passengers
from operating_stats
group by airline
order by total_passengers desc
limit 5;

-- what is the rank of each airline based on passenger traffic-- 
with airline_summary as (
	select airline,
    round(sum(passengers),2) as total_passengers
    from operating_stats
    group by airline
    )
select airline, total_passengers,
rank() over( order by total_passengers desc) as airline_rnk
from airline_summary;

-- how does passenger traffic change compared with the previous month-- 
with monthly_traffic as (
	select month,
    round(sum(passengers),2) as total_passengers
    from operating_stats
    group by month
    )
select month,total_passengers,
lag(total_passengers) over( order by month) as previous_month_passengers,
total_passengers-lag(total_passengers) over (order by month) as passenger_difference
from monthly_traffic
order by month;
    
 -- what is the month over month passenger growth percentage--  
WITH monthly_traffic AS (
    SELECT
        month,
        SUM(passengers) AS total_passengers
    FROM operating_stats
    GROUP BY month
),
traffic_comparison AS (
    SELECT
        month,
        total_passengers,
        LAG(total_passengers) OVER (
            ORDER BY month
        ) AS previous_month_passengers
    FROM monthly_traffic
)
SELECT
    month,
    total_passengers,
    previous_month_passengers,
    ROUND(
        (total_passengers - previous_month_passengers)
        / NULLIF(previous_month_passengers, 0) * 100,
        2
    ) AS mom_growth_pct
FROM traffic_comparison
ORDER BY month;

-- what is the yearly passenger growth compared with the previous year-- 
with yearly_traffic as(
	select left(month,4) as year,
    round(sum(passengers),2) as total_passengers
    from operating_stats
    group by year
    ),
traffic_comparison as(
	select year,
    total_passengers,
    lag(total_passengers) over(order by year) as previous_year_passengers
    from yearly_traffic
    )
select year,
total_passengers,
previous_year_passengers,
round((total_passengers-previous_year_passengers)
/nullif(previous_year_passengers,0)*100,2) as yoy_growth_percentage
from traffic_comparison
order by year;

-- cumulative passenger traffic over time-- 
with monthly_traffic as(
	select month,
    round(sum(passengers),2) as total_passengers
    from operating_stats
    group by month
    )
select month,
total_passengers,
sum(total_passengers) over(
order by month
rows between unbounded preceding
and current row) as cumulative_passengers
from monthly_traffic
order by month;

-- which airports are the top 3 in passenger traffic-- 
with airport_summary as(
	select airport,
    round(sum(passengers_total),2) as total_passengers
    from airport_traffic
    group by airport
    ),
airport_ranking as(
	select airport,
    total_passengers,
    dense_rank() over(
		order by total_passengers desc) as airport_rank
	from airport_summary
)
select * from airport_ranking
where airport_rank<=3;

-- which airlines have passenger load factors above the overall average-- 
select airline,
round(avg(passenger_load_factor_pct),2) as avg_load_factor
from operating_stats
group by airline
having avg(passenger_load_factor_pct)>(
	select avg(passenger_load_factor_pct)
    from operating_stats
)
order by avg_load_factor desc;









 