select *
from {{ref('scd_silver_airports')}}
 where airport_name = 'Los Angeles County Sheriff's Department HeliportN'