-- SQL Code to Add More Employee Rows with Holiday Tracking

-- ========== CREATE EMPLOYEES TABLE ==========
CREATE TABLE employees (
    roll_no INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    gender VARCHAR(10),
    salary DECIMAL(10, 2)
);

-- ========== CREATE HOLIDAYS TABLE ==========
CREATE TABLE employee_holidays (
    holiday_id INT PRIMARY KEY AUTO_INCREMENT,
    roll_no INT NOT NULL,
    month INT NOT NULL,
    year INT NOT NULL,
    holidays_taken INT DEFAULT 0,
    FOREIGN KEY (roll_no) REFERENCES employees(roll_no),
    UNIQUE KEY unique_month_year (roll_no, month, year)
);


-- ========== INSERT EMPLOYEE DATA ==========
INSERT INTO employees (roll_no, name, gender, salary) VALUES
(101, 'Rahul Kumar', 'Male', 50000),
(102, 'Priya Singh', 'Female', 55000),
(103, 'Amit Patel', 'Male', 48000),
(104, 'Neha Sharma', 'Female', 60000),
(105, 'Vikram Desai', 'Male', 52000),
(106, 'Anjali Verma', 'Female', 58000),
(107, 'Rohan Gupta', 'Male', 49000),
(108, 'Disha Patel', 'Female', 61000),
(109, 'Aditya Joshi', 'Male', 53000),
(110, 'Kavya Nair', 'Female', 59000),
(111, 'Sanjay Das', 'Male', 51000),
(112, 'Pooja Singh', 'Female', 62000),
(113, 'Nikhil Sharma', 'Male', 54000),
(114, 'Sneha Gupta', 'Female', 57000),
(115, 'Arjun Kumar', 'Male', 55000),
(116, 'Megha Reddy', 'Female', 63000);


-- ========== INSERT HOLIDAY DATA (January 2026) ==========
INSERT INTO employee_holidays (roll_no, month, year, holidays_taken) VALUES
(101, 1, 2026, 2),
(102, 1, 2026, 1),
(103, 1, 2026, 3),
(104, 1, 2026, 2),
(105, 1, 2026, 1),
(106, 1, 2026, 2),
(107, 1, 2026, 4),
(108, 1, 2026, 1),
(109, 1, 2026, 2),
(110, 1, 2026, 3),
(111, 1, 2026, 1),
(112, 1, 2026, 2),
(113, 1, 2026, 2),
(114, 1, 2026, 1),
(115, 1, 2026, 3),
(116, 1, 2026, 2);


-- ========== INSERT HOLIDAY DATA (February 2026) ==========
INSERT INTO employee_holidays (roll_no, month, year, holidays_taken) VALUES
(101, 2, 2026, 1),
(102, 2, 2026, 2),
(103, 2, 2026, 1),
(104, 2, 2026, 3),
(105, 2, 2026, 2),
(106, 2, 2026, 1),
(107, 2, 2026, 2),
(108, 2, 2026, 2),
(109, 2, 2026, 1),
(110, 2, 2026, 2),
(111, 2, 2026, 3),
(112, 2, 2026, 1),
(113, 2, 2026, 2),
(114, 2, 2026, 2),
(115, 2, 2026, 1),
(116, 2, 2026, 2);


-- ========== EMPLOYEE COUNT BY GENDER ==========
SELECT 
    gender,
    COUNT(*) AS employee_count
FROM employees
GROUP BY gender
ORDER BY gender;

-- ========== SALARY DEDUCTION CALCULATION ==========
-- Assuming: Per holiday deduction = salary / 30 (daily rate)

SELECT 
    e.roll_no,
    e.name,
    e.gender,
    e.salary,
    eh.month,
    eh.year,
    eh.holidays_taken,
    ROUND((e.salary / 30) * eh.holidays_taken, 2) AS holiday_deduction,
    ROUND(e.salary - ((e.salary / 30) * eh.holidays_taken), 2) AS net_salary
FROM employees e
LEFT JOIN employee_holidays eh ON e.roll_no = eh.roll_no
WHERE eh.month = 2 AND eh.year = 2026
ORDER BY e.roll_no;

-- ========== MONTHLY SALARY SUMMARY FOR ALL EMPLOYEES ==========
SELECT 
    e.roll_no,
    e.name,
    e.gender,
    e.salary AS gross_salary,
    COALESCE(eh.holidays_taken, 0) AS holidays_taken,
    ROUND((e.salary / 30) * COALESCE(eh.holidays_taken, 0), 2) AS deduction_amount,
    ROUND(e.salary - ((e.salary / 30) * COALESCE(eh.holidays_taken, 0)), 2) AS net_salary_after_deduction
FROM employees e
LEFT JOIN employee_holidays eh ON e.roll_no = eh.roll_no AND eh.month = 2 AND eh.year = 2026
ORDER BY e.roll_no;

-- ========== TOTAL DEDUCTION PER MONTH ==========
SELECT 
    eh.month,
    eh.year,
    COUNT(DISTINCT e.roll_no) AS total_employees,
    SUM(eh.holidays_taken) AS total_holidays_taken,
    ROUND(SUM((e.salary / 30) * eh.holidays_taken), 2) AS total_deduction
FROM employees e
INNER JOIN employee_holidays eh ON e.roll_no = eh.roll_no
WHERE eh.year = 2026
GROUP BY eh.month, eh.year
ORDER BY eh.month;

-- ========== EMPLOYEE HOLIDAY HISTORY (ALL MONTHS) ==========
SELECT 
    e.roll_no,
    e.name,
    e.gender,
    e.salary,
    eh.month,
    eh.year,
    eh.holidays_taken,
    ROUND((e.salary / 30) * eh.holidays_taken, 2) AS deduction
FROM employees e
INNER JOIN employee_holidays eh ON e.roll_no = eh.roll_no
ORDER BY eh.year DESC, eh.month DESC, e.roll_no;

-- ========== FINAL VERIFICATION QUERIES ========== 

-- View all employees
SELECT roll_no, name, gender, salary FROM employees ORDER BY roll_no;

-- Check for duplicate roll numbers
SELECT roll_no, COUNT(*) FROM employees GROUP BY roll_no HAVING COUNT(*) > 1;

-- Check for duplicate names
SELECT name, COUNT(*) FROM employees GROUP BY name HAVING COUNT(*) > 1;

-- Count of Male and Female Employees
SELECT 
    gender,
    COUNT(*) AS employee_count
FROM employees
GROUP BY gender
ORDER BY gender;

-- Detailed Summary with Percentage
SELECT 
    gender,
    COUNT(*) AS count,
    ROUND((COUNT(*) * 100.0 / (SELECT COUNT(*) FROM employees)), 2) AS percentage
FROM employees
GROUP BY gender
ORDER BY gender;