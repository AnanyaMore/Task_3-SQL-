-- Drop the table if it already exists (safe re-run)
DROP TABLE IF EXISTS employee;

-- Step 1: Create the table
CREATE TABLE employee (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    department TEXT,
    salary NUMERIC(10, 2),
    hire_date DATE DEFAULT CURRENT_DATE
);

-- Step 2: Insert sample data with NULLs and DEFAULTs
INSERT INTO employee (name, department, salary, hire_date)
VALUES
    ('Alice Johnson', 'HR', 55000, '2022-03-15'),
    ('Bob Smith', 'Engineering', 72000, NULL),            
    ('Charlie Lee', NULL, 48000, '2023-07-01'),          
    ('Dana King', 'Sales', NULL, '2023-01-10'),          
    ('Eva Green', 'Marketing', 62000, DEFAULT);          


--  SELECT * (All Columns)
SELECT * FROM employee;

--  SELECT specific columns
SELECT name, department, salary FROM employee;

--  WHERE clause (filtering by department)
SELECT * FROM employee
WHERE department = 'Engineering';

-- WHERE with AND (filtering by dept & salary)
SELECT * FROM employee
WHERE department = 'Engineering' AND salary > 60000;

--  WHERE with OR (any one condition true)
SELECT * FROM employee
WHERE department = 'Sales' OR salary < 50000;

--  LIKE (pattern matching)
SELECT * FROM employee
WHERE name LIKE 'A%';  -- names starting with A

--  LIKE (contains pattern)
SELECT * FROM employee
WHERE name LIKE '%son%';  -- names containing 'son'

--  BETWEEN (hire_date in range)
SELECT * FROM employee
WHERE hire_date BETWEEN '2022-01-01' AND '2023-12-31';

--  ORDER BY salary ascending
SELECT * FROM employee
ORDER BY salary ASC;

--  ORDER BY hire_date descending
SELECT * FROM employee
ORDER BY hire_date DESC;




