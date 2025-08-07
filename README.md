# Task_3-SQL-

# SQL Practice: Employee Table

This project demonstrates basic SQL operations on an `employee` table. The purpose is to learn and practice essential SQL queries like `SELECT`, `WHERE`, `AND`, `OR`, `LIKE`, `BETWEEN`, and `ORDER BY`.

---

## 📁 Table Structure

```sql
CREATE TABLE employee (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    department TEXT,
    salary NUMERIC(10, 2),
    hire_date DATE DEFAULT CURRENT_DATE
);
```

---

## 🧪 Sample Data

```sql
INSERT INTO employee (name, department, salary, hire_date)
VALUES
    ('Alice Johnson', 'HR', 55000, '2022-03-15'),
    ('Bob Smith', 'Engineering', 72000, NULL),
    ('Charlie Lee', NULL, 48000, '2023-07-01'),
    ('Dana King', 'Sales', NULL, '2023-01-10'),
    ('Eva Green', 'Marketing', 62000, DEFAULT);
```

---

## 🧠 SQL Operations Performed

### 1️⃣ SELECT Statements

```sql
-- Select all columns
SELECT * FROM employee;

-- Select specific columns
SELECT name, department, salary FROM employee;
```

---

### 2️⃣ Filtering: WHERE, AND, OR

```sql
-- Employees from Engineering department
SELECT * FROM employee
WHERE department = 'Engineering';

-- Engineering employees with salary > 60000
SELECT * FROM employee
WHERE department = 'Engineering' AND salary > 60000;

-- Employees in Sales OR with salary < 50000
SELECT * FROM employee
WHERE department = 'Sales' OR salary < 50000;
```

---

### 3️⃣ Pattern Matching with LIKE

```sql
-- Names starting with 'A'
SELECT * FROM employee
WHERE name LIKE 'A%';

-- Names containing 'son'
SELECT * FROM employee
WHERE name LIKE '%son%';
```

---

### 4️⃣ Range Filtering with BETWEEN

```sql
-- Employees hired between two dates
SELECT * FROM employee
WHERE hire_date BETWEEN '2022-01-01' AND '2023-12-31';
```

---

### 5️⃣ Sorting with ORDER BY

```sql
-- Sort by salary (low to high)
SELECT * FROM employee
ORDER BY salary ASC;

-- Sort by hire date (newest first)
SELECT * FROM employee
ORDER BY hire_date DESC;
```

---

## 🎯 Learning Outcomes

By working on this project, you’ll learn how to:

- Use `SELECT` to retrieve full or partial data
- Apply conditions using `WHERE`, `AND`, `OR`
- Perform wildcard searches using `LIKE`
- Filter data between ranges using `BETWEEN`
- Sort results using `ORDER BY`
- Handle `NULL` and `DEFAULT` values properly

---

## 💡 Notes

- `NULL` values in `salary` or `hire_date` should be handled with care in production.
- `DEFAULT CURRENT_DATE` auto-fills the current date if no hire date is provided.

---

## 🛠️ Tools Used

- PostgreSQL / MySQL (compatible syntax)
- SQL GUI (e.g., pgAdmin, MySQL Workbench, DBeaver)

---

## 📌 Author

Made with ❤️ by [Ananya More]
