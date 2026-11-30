


    select count(*) as row_count
    from AIRBNB.DBT_DEV.dim_listings_cleansed
    having count(*) < 10000000
