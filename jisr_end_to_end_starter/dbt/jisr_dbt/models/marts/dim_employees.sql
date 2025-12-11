select
  e.employee_id,
  e.employee_code,
  e.first_name_ar,
  e.last_name_ar,
  e.hire_date,
  e.status,
  min(c.start_date) as first_contract_start,
  max(c.active_until) as last_contract_end
from {{ ref('stg_employees') }} e
left join {{ ref('stg_contracts') }} c using (employee_id)
group by 1,2,3,4,5,6;
