-- 01_seed_raw_data.sql
-- Minimal sample data for quick testing

INSERT INTO raw.employees (employee_code, first_name_ar, last_name_ar, hire_date, status) VALUES
('E001','عبدالرحمن','القحطاني','2024-01-01','active'),
('E002','ندى','الغامدي','2024-03-15','active')
ON CONFLICT DO NOTHING;

INSERT INTO raw.employment_contracts (employee_id, contract_type, start_date, end_date, base_salary, housing_allowance, transport_allowance, currency) VALUES
(1,'fixed_term','2024-01-01',NULL,5000,2000,1000,'SAR'),
(2,'permanent','2024-03-15',NULL,6000,2500,1200,'SAR')
ON CONFLICT DO NOTHING;

INSERT INTO raw.salary_components (component_code, name_ar, component_type, taxable, default_amount, priority_order) VALUES
('BASIC','الراتب الأساسي','earning',TRUE,5000,10),
('HOU','بدل السكن','earning',TRUE,2000,20),
('TRANS','بدل النقل','earning',TRUE,1000,30),
('GOSI','اشتراك التأمينات','deduction',FALSE,750,90)
ON CONFLICT (component_code) DO NOTHING;
