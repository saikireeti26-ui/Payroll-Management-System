CREATE DATABASE IF NOT EXISTS payroll_db;
USE payroll_db;

-- Employee Table
CREATE TABLE IF NOT EXISTS employee (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    department VARCHAR(255),
    position VARCHAR(255),
    basic_salary DOUBLE NOT NULL
);

-- Payroll Table
CREATE TABLE IF NOT EXISTS payroll (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    employee_id BIGINT,
    month VARCHAR(20) NOT NULL,
    basic_salary DOUBLE,
    hra DOUBLE,
    allowances DOUBLE,
    deductions DOUBLE,
    tax DOUBLE,
    net_salary DOUBLE,
    status VARCHAR(20),
    FOREIGN KEY (employee_id) REFERENCES employee(id)
);

-- Payslip Table
CREATE TABLE IF NOT EXISTS payslip (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    payroll_id BIGINT,
    generated_date DATETIME,
    FOREIGN KEY (payroll_id) REFERENCES payroll(id)
);
