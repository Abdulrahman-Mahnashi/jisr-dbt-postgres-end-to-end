with base as (
  select * from {{ source('jisr_raw','employment_contracts') }}
)
select
  contract_id,
  employee_id,
  lower(contract_type) as contract_type,
  start_date,
  end_date,
  base_salary,
  housing_allowance,
  transport_allowance,
  currency,
  coalesce(end_date, current_date) as active_until
from base;
