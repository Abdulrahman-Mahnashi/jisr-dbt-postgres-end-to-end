with base as (
  select * from {{ source('jisr_raw','employees') }}
)
select
  employee_id,
  employee_code,
  trim(first_name_ar) as first_name_ar,
  trim(last_name_ar) as last_name_ar,
  hire_date,
  lower(status) as status
from base;
