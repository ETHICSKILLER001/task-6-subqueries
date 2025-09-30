CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    salary DECIMAL(10,2),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    emp_id INT,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

-- Insert sample data
INSERT INTO departments VALUES (1, 'HR'), (2, 'IT'), (3, 'Finance');

INSERT INTO employees VALUES 
(101, 'Alice', 60000, 1),
(102, 'Bob', 45000, 2),
(103, 'Charlie', 70000, 2),
(104, 'David', 50000, 3),
(105, 'Eva', 55000, 1);

INSERT INTO projects VALUES 
(201, 101),
(202, 103),
(203, 105);
