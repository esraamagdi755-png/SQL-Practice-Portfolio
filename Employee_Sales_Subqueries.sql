/* SQL Practice: Advanced Filtering and Subqueries
Dataset: Employees and Sales
*/

-- 1. عرض كل الموظفين الموجودين في جدول المبيعات
SELECT * FROM Employees
WHERE EmployeeID IN (SELECT EmployeeID FROM Sales);

-- 2. عرض الموظفين الذين قاموا ببيع 'Laptop' فقط
SELECT * FROM Employees
WHERE EmployeeID IN (
    SELECT EmployeeID FROM Sales
    WHERE ProductName = 'Laptop'
);

-- 3. عرض المبيعات التي تمت بواسطة موظفي قسم الـ 'IT'
SELECT * FROM Sales
WHERE EmployeeID IN (
    SELECT EmployeeID FROM Employees
    WHERE Department = 'IT'
);

-- 4. عرض الموظفين الذين رواتبهم أعلى من "أي" موظف في قسم الـ 'HR'
SELECT * FROM Employees
WHERE Salary > ANY (
    SELECT Salary FROM Employees
    WHERE Department = 'HR'
);

-- 5. عرض كل بيانات الموظفين (استعلام عام)
SELECT * FROM Employees;