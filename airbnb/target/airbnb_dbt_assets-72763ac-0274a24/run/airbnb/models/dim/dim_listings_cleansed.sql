
  create or replace   view AIRBNB.DBT_DEV.dim_listings_cleansed
  
  
  
  
  as (
    

with  __dbt__cte__src_listings as (
with raw_listings as (
    select * from AIRBNB.raw.raw_listings
)
select id as listing_id, 
       name as listing_name,
       listing_url,
       room_type,
       minimum_nights,
       host_id,
       price as price_str,
       created_at,
       updated_at
from raw_listings
), scr_listings as (
    select *
    from __dbt__cte__src_listings
)

select 
       listing_id,
       listing_name,
       room_type,
       CASE WHEN minimum_nights = 0 THEN 1 
       ELSE minimum_nights 
       END as minimum_nights,
       host_id,
       REPLACE(price_str, '$') :: NUMBER(10,2) AS price,
       price_str,
       created_at,
       updated_at
from scr_listings
  );

