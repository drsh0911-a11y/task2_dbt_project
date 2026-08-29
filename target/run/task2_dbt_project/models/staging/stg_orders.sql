
  create or replace   view ECOMMERCE_DB.RAW_ECOMMERCE.stg_orders
  
  
  
  
  as (
    select
    order_id,
    customer_id,
    order_date,
    amount,
    status
from ECOMMERCE_DB.RAW_ECOMMERCE.raw_orders
  );

