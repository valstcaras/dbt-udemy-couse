
    
    
    
    

    delete from AIRBNB.DBT_DEV.fct_reviews DBT_INTERNAL_TARGET
    where (
    DBT_INTERNAL_TARGET.review_date >= to_timestamp_tz('2016-01-01 00:00:00+00:00')
    and DBT_INTERNAL_TARGET.review_date < to_timestamp_tz('2017-01-01 00:00:00+00:00')
    
    );insert into AIRBNB.DBT_DEV.fct_reviews ("UNIQUE_REVIEW_ID", "REVIEW_ID", "REVIEW_DATE", "REVIEWER_NAME", "REVIEW_TEXT", "REVIEW_SENTIMENT")
    (
        select "UNIQUE_REVIEW_ID", "REVIEW_ID", "REVIEW_DATE", "REVIEWER_NAME", "REVIEW_TEXT", "REVIEW_SENTIMENT"
        from AIRBNB.DBT_DEV.fct_reviews__dbt_tmp_2016
    )
