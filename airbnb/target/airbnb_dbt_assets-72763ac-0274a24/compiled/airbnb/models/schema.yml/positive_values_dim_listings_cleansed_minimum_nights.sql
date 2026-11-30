
    select *
    from AIRBNB.DBT_DEV.dim_listings_cleansed
    where minimum_nights <= 0
