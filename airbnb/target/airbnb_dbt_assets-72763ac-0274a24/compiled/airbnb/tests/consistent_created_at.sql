select * 
from AIRBNB.DBT_DEV.fct_reviews  as r
left join AIRBNB.DBT_DEV.dim_listings_cleansed as d
on r.review_id = d.listing_id
where r.review_date < d.created_at