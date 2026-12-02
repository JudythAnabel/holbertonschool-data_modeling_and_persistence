PRAGMA foreign_keys = ON;

CREATE TABLE departments (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    location TEXT NOT NULL,
    manager_email TEXT NOT NULL
);

CREATE TABLE employees (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    department_id INTEGER NOT NULL,
    FOREIGN KEY (department_id) REFERENCES departments(id)
);

INSERT INTO departments (id, name, location, manager_email)
SELECT DISTINCT department_id, department_name, department_location, department_manager_email
FROM employees_departments;

INSERT INTO employees (id, name, email, department_id)
SELECT employee_id, employee_name, employee_email, department_id
FROM employees_departments;
