with base as (
  select * from {{ source('jisr_raw','salary_components') }}
)
select
  component_code,
  name_ar,
  lower(component_type) as component_type,
  taxable,
  default_amount,
  priority_order
from base;
