
  create or replace   view ECOMMERCE_DB.RAW_ECOMMERCE.stg_customers
  
  
  
  
  as (
    select
    customer_id,
    first_name,
    last_name,
    city
from ECOMMERCE_DB.RAW_ECOMMERCE.raw_customers
  );

