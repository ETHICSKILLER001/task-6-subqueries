# Task 6: Subqueries and Nested Queries

## 📌 Objective
Practice **subqueries** in `SELECT`, `WHERE`, and `FROM` to build advanced SQL query logic.

## 🛠 Tools
- DB Browser for SQLite / MySQL Workbench  

## 📘 Key Concepts
- Subqueries
- Correlated subqueries
- Derived tables
- EXISTS
- Scalar subqueries

---

## 📊 SQL Queries

### 1. Subquery in SELECT
```sql
SELECT e.emp_id,
       e.name,
       (SELECT dept_name
        FROM departments d
        WHERE d.dept_id = e.dept_id) AS department
FROM employees e;
```

### 2. Subquery in WHERE
```sql
SELECT name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);
```

### 3. Correlated Subquery
```sql
SELECT e1.name, e1.salary
FROM employees e1
WHERE salary > (SELECT AVG(e2.salary)
                FROM employees e2
                WHERE e2.dept_id = e1.dept_id);
```

### 4. Subquery in FROM (Derived Table)
```sql
SELECT dept_id, avg_salary
FROM (
    SELECT dept_id, AVG(salary) AS avg_salary
    FROM employees
    GROUP BY dept_id
) AS dept_avg
WHERE avg_salary > 50000;
```

### 5. Using EXISTS
```sql
SELECT name
FROM employees e
WHERE EXISTS (SELECT 1
              FROM projects p
              WHERE p.emp_id = e.emp_id);
```

---

## 📄 Interview Q&A

1. **What is a subquery?** A query inside another query.  
2. **Difference between subquery and join?** Subquery = nested query; Join = combines rows.  
3. **What is a correlated subquery?** A subquery that depends on outer query.  
4. **Can subqueries return multiple rows?** Yes, with IN/EXISTS.  
5. **How does EXISTS work?** Checks if subquery returns rows.  
6. **Performance impact?** Correlated subqueries may be slow, joins often faster.  
7. **What is scalar subquery?** Returns exactly one value.  
8. **Where can we use subqueries?** SELECT, WHERE, FROM, HAVING.  
9. **Can a subquery be in FROM?** Yes → Derived table.  
10. **What is a derived table?** Temporary table from a subquery in FROM.  

---

## 📂 How to Run
1. Import `sample_dataset.sql` into SQLite/MySQL.  
2. Run queries from `task6_subqueries.sql`.  
3. Verify results with screenshots.  
