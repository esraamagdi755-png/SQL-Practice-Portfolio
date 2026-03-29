/* Analysis: Max unit price for Electronics by Region
Target: Regions where max price exceeds 1000
*/

SELECT 
    Region, 
    MAX(UnitPrice) AS Max_Unit_Price
FROM sales
WHERE ProductCategory = 'Electronics'
GROUP BY Region
HAVING MAX(UnitPrice) > 1000;
