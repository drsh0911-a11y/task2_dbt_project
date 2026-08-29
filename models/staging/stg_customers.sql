select
    customer_id,
    first_name,
    last_name,
    city
from {{ ref('raw_customers') }}