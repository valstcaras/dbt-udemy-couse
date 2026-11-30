
  
    

create or replace transient table AIRBNB.DBT_DEV.dim_hosts_cleansed_v2
    
  (
    host_id integer not null,
    is_superhost TEXT,
    updated_at timestamp,
    created_at timestamp,
    host_name TEXT not null,
    
    primary key (host_id)
    )

    
    
    
    as (
    select host_id, is_superhost, updated_at, created_at, host_name
    from (
        
with  __dbt__cte__src_hosts as (
with raw_hosts as (
    select * from AIRBNB.raw.raw_hosts
)

select id as host_id,
       is_superhost,
       name as host_name,
       created_at,
       updated_at
from raw_hosts
), src_hosts as (
    select *
    from __dbt__cte__src_hosts
)

select host_id,
       is_superhost,
       NVL(host_name, 'N/A') as host_name,
       created_at,
       updated_at
from src_hosts
    ) as model_subq
    )
;


  