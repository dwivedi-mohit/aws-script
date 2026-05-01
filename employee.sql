CREATE TABLE IF NOT EXISTS employee (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_name VARCHAR(100),
    department VARCHAR(50),
    salary INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO employee (emp_name, department, salary) VALUES
('Rahul','IT',50000),
('Anita','IT',50000),
('Vikas','IT',50000),
('Priya','IT',50000),
('Amit','IT',50000);
