select
  component_code,
  name_ar,
  component_type,
  taxable,
  default_amount,
  priority_order
from {{ ref('stg_salary_components') }};
