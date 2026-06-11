# Payroll Management System

A full-stack Payroll Management System built with Spring Boot, Vanilla JavaScript, and MySQL.

## Tech Stack
- **Frontend**: HTML, CSS, JavaScript (Vanilla JS)
- **Backend**: Java (Spring Boot)
- **Database**: MySQL
- **Communication**: REST API (JSON)

## Folder Structure
- `backend/`: Spring Boot project
- `frontend/`: Static HTML, CSS, JS files
- `database/`: SQL scripts for database schema

## Prerequisites
- Java 17 or higher
- Maven
- MySQL Server

## Setup Instructions

### 1. Database Setup
1. Open your MySQL client (e.g., MySQL Workbench, Command Line).
2. Execute the script in `database/schema.sql` to create the database and tables.
3. Update `backend/src/main/resources/application.properties` with your MySQL username and password.

### 2. Backend Setup
1. Navigate to the `backend/` directory.
2. Run the command:
   ```bash
   mvn clean install
   mvn spring-boot:run
   ```
3. The server will start at `http://localhost:8080`.

### 3. Frontend Setup
1. Open the `frontend/` directory.
2. Open `index.html` in any modern web browser.
3. Use the following credentials to login:
   - **Username**: `admin`
   - **Password**: `admin123`

## Features
- **Admin Login**: Secure login for administrators.
- **Dashboard**: Overview of total employees, monthly payroll, and payment status.
- **Employee Management**: CRUD operations for employee records.
- **Payroll Processing**: Monthly payroll calculation and status management.
- **Payslip Generation**: Generate and print payslips for employees.
- **Reports**: Monthly payroll reports and filtering.

## Sample JSON Data

### Employee API (`GET /api/employees`)
```json
[
  {
    "id": 1,
    "name": "John Doe",
    "department": "Engineering",
    "position": "Software Engineer",
    "basicSalary": 50000.0
  },
  {
    "id": 2,
    "name": "Jane Smith",
    "department": "HR",
    "position": "HR Manager",
    "basicSalary": 60000.0
  }
]
```

### Payroll API (`GET /api/payroll`)
```json
[
  {
    "id": 1,
    "employee": {
      "id": 1,
      "name": "John Doe",
      "department": "Engineering",
      "position": "Software Engineer",
      "basicSalary": 50000.0
    },
    "month": "2026-01",
    "basicSalary": 50000.0,
    "hra": 5000.0,
    "allowances": 2000.0,
    "deductions": 1000.0,
    "tax": 5000.0,
    "netSalary": 51000.0,
    "status": "PAID"
  }
]
```
