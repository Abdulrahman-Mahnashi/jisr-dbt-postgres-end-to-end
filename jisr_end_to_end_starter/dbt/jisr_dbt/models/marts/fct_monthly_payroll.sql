with emp as (
  select * from {{ ref('stg_employees') }}
),
con as (
  select * from {{ ref('stg_contracts') }}
),
base as (
  select
    e.employee_id,
    date_trunc('month', current_date) as payroll_month,
    c.base_salary,
    c.housing_allowance,
    c.transport_allowance
  from emp e
  join con c using (employee_id)
  where c.start_date <= current_date 
    and (c.end_date is null or c.end_date >= current_date)
),
calc as (
  select
    employee_id,
    payroll_month,
    base_salary + housing_allowance + transport_allowance as gross_salary,
    0.0::numeric as other_earnings,
    750.0::numeric as statutory_deductions,
    (base_salary + housing_allowance + transport_allowance) - 750.0 as net_salary
  from base
)
select * from calc;
