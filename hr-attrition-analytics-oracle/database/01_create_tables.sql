CREATE TABLE swa_departments (
    department_id   NUMBER PRIMARY KEY,
    department_name VARCHAR2(100) NOT NULL
);

CREATE TABLE swa_positions (
    position_id   NUMBER PRIMARY KEY,
    position_name VARCHAR2(100) NOT NULL
);

CREATE TABLE swa_employees (
    employee_id   NUMBER PRIMARY KEY,
    full_name     VARCHAR2(150) NOT NULL,
    email         VARCHAR2(150),
    hire_date     DATE NOT NULL,
    department_id NUMBER NOT NULL,
    position_id   NUMBER NOT NULL,
    status        VARCHAR2(20),
    created_at    DATE,
    updated_at    DATE,
    CONSTRAINT fk_emp_dept FOREIGN KEY (department_id)
        REFERENCES swa_departments(department_id),
    CONSTRAINT fk_emp_pos FOREIGN KEY (position_id)
        REFERENCES swa_positions(position_id)
);

CREATE TABLE swa_terminations (
    termination_id     NUMBER PRIMARY KEY,
    employee_id        NUMBER NOT NULL,
    termination_date   DATE NOT NULL,
    termination_reason VARCHAR2(200),
    created_at         DATE,
    CONSTRAINT fk_term_emp FOREIGN KEY (employee_id)
        REFERENCES swa_employees(employee_id)
);