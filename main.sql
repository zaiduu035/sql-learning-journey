-- CREATE TABLE departments(
--     department_id SERIAL PRIMARY KEY, 
--     deparment_name VARCHAR(50) NOT NULL
-- );

-- INSERT INTO departments(deparment_name)
-- VALUES
-- ('Sales')
-- ('Support')
-- ('Warehouse');

-- SELECT * FROM departments;

CREATE TABLE employee(
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20),
    bio TEXT,
    job_title VARCHAR(50) NOT NULL,
    salary INT NOT NULL CHECK(salary > 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    hire_date DATE NOT NULL,
    last_login TIMESTAMP, 
    employee_status VARCHAR(50) NOT NULL DEFAULT 'active'
                            CHECK(
                                employee_status IN ('active', 'on_leave', 'terminated')
                            ),
    created_at TIMESTAMP NOT NULL DEFAULT now(), 
    department_id INT REFERENCES departments(department_id),
    manager_id INT REFERENCES employee(employee_id)
    );


INSERT INTO employee ( first_name, last_name, email, phone, bio, job_title, salary, is_active, hire_date, last_login, employee_status, created_at, department_id, manager_id
)
VALUES
    ('Vikram', 'Singh', 'vikram@gmail.com', '9876543210', 'Java developer with backend development skills', 'Java Developer', 45000, TRUE, '2025-01-15', '2026-12-10 09:30:00', 'active', NOW(), NULL, NULL ),
    ('Ankit', 'Verma', 'ankit@gmail.com', '9876543211', 'Human resource management specialist', 'HR Executive', 30000, TRUE, '2025-03-20', '2026-12-11 10:00:00', 'active', NOW(), NULL, 1 ),
    ('Simran', 'Kaur', 'simran@gmail.com', '9876543212', 'Creative UI and UX designer', 'UI Designer', 40000, TRUE, '2025-05-10', NULL, 'active', NOW(), NULL, 1),
    ('Mohit', 'Sharma', 'mohit@gmail.com', '9876543213', 'Experienced database administrator', 'Database Administrator', 60000, TRUE, '2024-08-15', '2026-12-12 11:30:00', 'active', NOW(), NULL, NULL),
    ('Riya', 'Khan', 'riya@gmail.com', '9876543214', 'Software testing and quality assurance specialist', 'Software Tester', 35000, TRUE, '2025-09-01', NULL, 'on_leave', NOW(), NULL, 4);

SELECT * FROM employee;
--  to add column into the table 
ALTER TABLE employee
ADD COLUMN internal_note  VARCHAR(100) NOT NULL DEFAULT 'N/A';
-- to rename the column into the table 
ALTER TABLE employee
RENAME COLUMN internal_note TO hr_note;
-- to remove the column form the table
ALTER TABLE employee
DROP COLUMN hr_note;
