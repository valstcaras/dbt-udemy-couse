
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
        select *
        from AIRBNB.DBT_DEV__TEST_FAILURES.minimum_row_count_dim_listings_cleansed_10000000
    
      
    ) dbt_internal_test