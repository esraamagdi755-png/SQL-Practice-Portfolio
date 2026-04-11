SQL Sales Analysis Project

### Questions and Solutions:

#### 1. Total sales for each employee
```sql
SELECT e.EmployeeName, SUM(s.Amount) AS TotalSales
FROM Employees e
JOIN Sales s ON e.EmployeeID = s.EmployeeID
GROUP BY e.EmployeeName

2. Count the number of sales transactions for each employee.
SELECT e.EmployeeName, COUNT(s.SaleID) AS SalesCount
FROM Employees e
JOIN Sales s ON e.EmployeeID = s.EmployeeID
GROUP BY e.EmployeeName

3• Find the employee with the highest total sales.
SELECT TOP 1 e.EmployeeName, SUM(s.Amount) AS TotalSales
FROM Employees e
JOIN Sales s ON e.EmployeeID = s.EmployeeID
GROUP BY e.EmployeeName
ORDER BY TotalSales DESC

4• Display employees whose total sales are greater than 5000.
SELECT e.EmployeeName, SUM(s.Amount) AS TotalSales
FROM Employees e
JOIN Sales s ON e.EmployeeID = s.EmployeeID
GROUP BY e.EmployeeName
HAVING SUM(s.Amount) > 5000;

5• Retrieve the department with the highest total sales.
SELECT TOP 1 d.DepartmentName, SUM(s.Amount) AS TotalDeptSales
FROM Departments d
JOIN Employees e ON d.DepartmentID = e.DepartmentID
JOIN Sales s ON e.EmployeeID = s.EmployeeID
GROUP BY d.DepartmentName
ORDER BY TotalDeptSales DESC;


