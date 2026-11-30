
    
    
    
    

    delete from AIRBNB.DBT_DEV_MART.mart_fullmoon_reviews DBT_INTERNAL_TARGET
    where (
    DBT_INTERNAL_TARGET.review_date >= to_timestamp_tz('2019-01-01 00:00:00+00:00')
    and DBT_INTERNAL_TARGET.review_date < to_timestamp_tz('2020-01-01 00:00:00+00:00')
    
    );insert into AIRBNB.DBT_DEV_MART.mart_fullmoon_reviews ("UNIQUE_REVIEW_ID", "REVIEW_ID", "REVIEW_DATE", "REVIEWER_NAME", "REVIEW_TEXT", "REVIEW_SENTIMENT", "IS_FULL_MOON")
    (
        select "UNIQUE_REVIEW_ID", "REVIEW_ID", "REVIEW_DATE", "REVIEWER_NAME", "REVIEW_TEXT", "REVIEW_SENTIMENT", "IS_FULL_MOON"
        from AIRBNB.DBT_DEV_MART.mart_fullmoon_reviews__dbt_tmp_2019
    )
