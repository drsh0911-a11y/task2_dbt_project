
  
    

create or replace transient table ECOMMERCE_DB.RAW_ECOMMERCE.customer_order_summary
    
    
    
    
    

    as (select
    c.customer_id,
    c.first_name,
    c.last_name,
    count(o.order_id) as total_orders,
    coalesce(sum(o.amount), 0) as total_spend
from ECOMMERCE_DB.RAW_ECOMMERCE.stg_customers c
left join ECOMMERCE_DB.RAW_ECOMMERCE.stg_orders o 
    on c.customer_id = o.customer_id
group by 1, 2, 3
    )
;


  