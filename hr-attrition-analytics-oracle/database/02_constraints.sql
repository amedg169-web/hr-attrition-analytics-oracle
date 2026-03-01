ALTER TABLE swa_employees
ADD CONSTRAINT chk_employee_status
CHECK (status IN ('ACTIVE','TERMINATED'));