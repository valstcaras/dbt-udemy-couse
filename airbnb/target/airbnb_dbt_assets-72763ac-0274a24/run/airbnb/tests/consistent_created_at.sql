
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
        select *
        from AIRBNB.DBT_DEV__TEST_FAILURES.consistent_created_at
    
      
    ) dbt_internal_test