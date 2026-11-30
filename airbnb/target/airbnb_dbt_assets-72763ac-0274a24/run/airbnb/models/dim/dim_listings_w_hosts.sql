
  
    

create or replace transient table AIRBNB.DBT_DEV.dim_listings_w_hosts
    
    
    
    as (with l as (
    select * from AIRBNB.DBT_DEV.dim_listings_cleansed
), 
h as (
    select * from AIRBNB.DBT_DEV.dim_hosts_cleansed_v1
)

select l.listing_id,
       l.listing_name,
       l.room_type,
       l.minimum_nights,
       l.price,
       l.price_str,
       l.host_id,
       h.host_name,
       h.is_superhost as host_is_superhost,
       l.created_at,
       GREATEST(l.updated_at, h.updated_at) as updated_at
from l
left join h on l.host_id = h.host_id
    )
;


  