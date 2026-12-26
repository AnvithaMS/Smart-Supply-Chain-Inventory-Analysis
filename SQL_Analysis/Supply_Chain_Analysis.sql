CREATE DATABASE supply_chain_analysis;
USE supply_chain_analysis;
CREATE TABLE supply_chain (
    Date DATE,
    SKU_ID VARCHAR(50),
    Warehouse_ID VARCHAR(20),
    Supplier_ID VARCHAR(20),
    Region VARCHAR(20),
    Units_Sold INT,
    Inventory_Level INT,
    Supplier_Lead_Time INT,
    Reorder_Point INT,
    Order_Quantity INT,
    Unit_Cost DECIMAL(10,2),
    Unit_Price DECIMAL(10,2),
    Promotion INT,
    Stockout INT,
    Demand_Forecast DECIMAL(10,2),
    Revenue DECIMAL(12,2)
);

USE supply_chain_analysis;

SELECT COUNT(*) 
FROM supply_chain;

USE supply_chain_analysis;

SELECT COUNT(*) 
FROM supply_chain;

USE supply_chain_analysis;

TRUNCATE TABLE supply_chain;

SELECT COUNT(*) 
FROM supply_chain;

DESCRIBE supply_chain;

SELECT *
FROM supply_chain
LIMIT 10;

SELECT
    SUM(Date IS NULL) AS missing_dates,
    SUM(SKU_ID IS NULL) AS missing_sku,
    SUM(Warehouse_ID IS NULL) AS missing_warehouse,
    SUM(Supplier_ID IS NULL) AS missing_supplier,
    SUM(Region IS NULL) AS missing_region,
    SUM(Units_Sold IS NULL) AS missing_units_sold,
    SUM(Inventory_Level IS NULL) AS missing_inventory,
    SUM(Supplier_Lead_Time IS NULL) AS missing_lead_time,
    SUM(Reorder_Point IS NULL) AS missing_reorder_point,
    SUM(Order_Quantity IS NULL) AS missing_order_quantity,
    SUM(Unit_Cost IS NULL) AS missing_unit_cost,
    SUM(Unit_Price IS NULL) AS missing_unit_price,
    SUM(Promotion IS NULL) AS missing_promotion,
    SUM(Stockout IS NULL) AS missing_stockout,
    SUM(Demand_Forecast IS NULL) AS missing_forecast,
    SUM(Revenue IS NULL) AS missing_revenue
FROM supply_chain;

SELECT COUNT(*) AS duplicate_records
FROM (
    SELECT Date, SKU_ID, Warehouse_ID, Supplier_ID, Region,
           Units_Sold, Inventory_Level, Supplier_Lead_Time,
           Reorder_Point, Order_Quantity, Unit_Cost, Unit_Price,
           Promotion, Stockout, Demand_Forecast, Revenue
    FROM supply_chain
    GROUP BY Date, SKU_ID, Warehouse_ID, Supplier_ID, Region,
             Units_Sold, Inventory_Level, Supplier_Lead_Time,
             Reorder_Point, Order_Quantity, Unit_Cost, Unit_Price,
             Promotion, Stockout, Demand_Forecast, Revenue
    HAVING COUNT(*) > 1
) AS duplicates;

SELECT
    MIN(Date) AS first_date,
    MAX(Date) AS last_date
FROM supply_chain;

SELECT DISTINCT Region
FROM supply_chain
ORDER BY Region;

SELECT DISTINCT Warehouse_ID
FROM supply_chain
ORDER BY Warehouse_ID;

SELECT DISTINCT Supplier_ID
FROM supply_chain
ORDER BY Supplier_ID;

SELECT Promotion, COUNT(*) AS record_count
FROM supply_chain
GROUP BY Promotion
ORDER BY Promotion;

SELECT Stockout, COUNT(*) AS record_count
FROM supply_chain
GROUP BY Stockout
ORDER BY Stockout;

SELECT SUM(Units_Sold) AS Total_Units_Sold
FROM supply_chain;

SELECT SUM(Revenue) AS Total_Revenue
FROM supply_chain;

SELECT SUM(Units_Sold * Unit_Cost) AS Total_Cost
FROM supply_chain;

SELECT
    SUM(Revenue) - SUM(Units_Sold * Unit_Cost) AS Gross_Profit
FROM supply_chain;

SELECT
    ((SUM(Revenue) - SUM(Units_Sold * Unit_Cost))
    / SUM(Revenue)) * 100 AS Gross_Profit_Margin
FROM supply_chain;

SELECT AVG(Unit_Cost) AS Average_Unit_Cost
FROM supply_chain;

SELECT AVG(Unit_Price) AS Average_Unit_Price
FROM supply_chain;

SELECT AVG(Supplier_Lead_Time) AS Average_Lead_Time
FROM supply_chain;

SELECT AVG(Demand_Forecast) AS Average_Demand_Forecast
FROM supply_chain;

SELECT AVG(Reorder_Point) AS Average_Reorder_Point
FROM supply_chain;

SELECT AVG(Order_Quantity) AS Average_Order_Quantity
FROM supply_chain;

SELECT AVG(Units_Sold) AS Average_Units_Sold
FROM supply_chain;

SELECT SUM(Inventory_Level) AS Total_Inventory
FROM supply_chain;

SELECT
    MONTH(Date) AS Sales_Month,
    SUM(Units_Sold) AS Total_Units_Sold,
    SUM(Revenue) AS Total_Revenue
FROM supply_chain
GROUP BY MONTH(Date)
ORDER BY Sales_Month;

SELECT
    Region,
    SUM(Units_Sold) AS Total_Units_Sold,
    SUM(Revenue) AS Total_Revenue
FROM supply_chain
GROUP BY Region
ORDER BY Total_Revenue DESC;

SELECT
    Warehouse_ID,
    SUM(Units_Sold) AS Total_Units_Sold,
    SUM(Revenue) AS Total_Revenue,
    AVG(Inventory_Level) AS Average_Inventory
FROM supply_chain
GROUP BY Warehouse_ID
ORDER BY Total_Revenue DESC;

SELECT
    Supplier_ID,
    SUM(Units_Sold) AS Total_Units_Sold,
    SUM(Revenue) AS Total_Revenue,
    AVG(Supplier_Lead_Time) AS Average_Lead_Time
FROM supply_chain
GROUP BY Supplier_ID
ORDER BY Total_Revenue DESC;

SELECT
    Promotion,
    COUNT(*) AS Total_Records,
    SUM(Units_Sold) AS Total_Units_Sold,
    SUM(Revenue) AS Total_Revenue,
    AVG(Units_Sold) AS Average_Units_Sold
FROM supply_chain
GROUP BY Promotion
ORDER BY Promotion;

SELECT
    Warehouse_ID,
    AVG(Inventory_Level) AS Average_Inventory,
    AVG(Reorder_Point) AS Average_Reorder_Point
FROM supply_chain
GROUP BY Warehouse_ID
ORDER BY Warehouse_ID;

SELECT
    Region,
    AVG(Demand_Forecast) AS Average_Demand_Forecast,
    AVG(Units_Sold) AS Average_Actual_Sales
FROM supply_chain
GROUP BY Region
ORDER BY Region;

SELECT
    SKU_ID,
    SUM(Units_Sold) AS Total_Units_Sold,
    SUM(Revenue) AS Total_Revenue
FROM supply_chain
GROUP BY SKU_ID
ORDER BY Total_Revenue DESC
LIMIT 10;

SELECT
    Stockout,
    COUNT(*) AS Total_Records,
    SUM(Units_Sold) AS Total_Units_Sold
FROM supply_chain
GROUP BY Stockout;

SELECT
    Order_Quantity,
    COUNT(*) AS Total_Records
FROM supply_chain
GROUP BY Order_Quantity
ORDER BY Order_Quantity;

SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN Order_Quantity = 0 THEN 1 ELSE 0 END) AS Zero_Order_Records,
    ROUND(
        SUM(CASE WHEN Order_Quantity = 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Zero_Order_Percentage
FROM supply_chain;

SELECT
    YEAR(Date) AS Sales_Year,
    MONTH(Date) AS Sales_Month,
    COUNT(*) AS Total_Records,
    SUM(Revenue) AS Total_Revenue
FROM supply_chain
GROUP BY YEAR(Date), MONTH(Date)
ORDER BY Sales_Year, Sales_Month;

SELECT
    Region,
    SUM(Revenue) AS Total_Revenue
FROM supply_chain
GROUP BY Region
ORDER BY Total_Revenue DESC
LIMIT 1;

SELECT
    Warehouse_ID,
    SUM(Revenue) AS Total_Revenue
FROM supply_chain
GROUP BY Warehouse_ID
ORDER BY Total_Revenue DESC
LIMIT 1;

SELECT
    Supplier_ID,
    SUM(Revenue) AS Total_Revenue
FROM supply_chain
GROUP BY Supplier_ID
ORDER BY Total_Revenue DESC
LIMIT 1;

SELECT
    Region,
    SUM(Revenue) AS Total_Revenue
FROM supply_chain
GROUP BY Region
ORDER BY Total_Revenue ASC
LIMIT 1;

SELECT
    SKU_ID,
    SUM(Revenue) AS Total_Revenue
FROM supply_chain
GROUP BY SKU_ID
ORDER BY Total_Revenue DESC
LIMIT 1;

SELECT
    Warehouse_ID,
    SUM(Revenue) AS Total_Revenue
FROM supply_chain
GROUP BY Warehouse_ID
ORDER BY Total_Revenue ASC
LIMIT 1;

SELECT
    Supplier_ID,
    AVG(Supplier_Lead_Time) AS Average_Lead_Time
FROM supply_chain
GROUP BY Supplier_ID
ORDER BY Average_Lead_Time DESC
LIMIT 1;

SELECT
    Supplier_ID,
    AVG(Supplier_Lead_Time) AS Average_Lead_Time
FROM supply_chain
GROUP BY Supplier_ID
ORDER BY Average_Lead_Time ASC
LIMIT 1;

SELECT
    Promotion,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    ROUND(AVG(Revenue), 2) AS Average_Revenue
FROM supply_chain
GROUP BY Promotion
ORDER BY Promotion;

SELECT
    Region,
    Promotion,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM supply_chain
GROUP BY Region, Promotion
ORDER BY Region, Promotion;

SELECT
    Region,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    ROUND(SUM(Units_Sold * Unit_Cost), 2) AS Total_Cost,
    ROUND(SUM(Revenue) - SUM(Units_Sold * Unit_Cost), 2) AS Gross_Profit
FROM supply_chain
GROUP BY Region
ORDER BY Gross_Profit DESC;

SELECT
    Warehouse_ID,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    ROUND(SUM(Units_Sold * Unit_Cost), 2) AS Total_Cost,
    ROUND(SUM(Revenue) - SUM(Units_Sold * Unit_Cost), 2) AS Gross_Profit
FROM supply_chain
GROUP BY Warehouse_ID
ORDER BY Gross_Profit DESC;

SELECT
    Supplier_ID,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    ROUND(SUM(Units_Sold * Unit_Cost), 2) AS Total_Cost,
    ROUND(SUM(Revenue) - SUM(Units_Sold * Unit_Cost), 2) AS Gross_Profit
FROM supply_chain
GROUP BY Supplier_ID
ORDER BY Gross_Profit DESC;

SELECT 
    SKU_ID,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    ROUND(SUM(Units_Sold * Unit_Cost), 2) AS Total_Cost,
    ROUND(SUM(Revenue) - SUM(Units_Sold * Unit_Cost),
            2) AS Gross_Profit
FROM
    supply_chain
GROUP BY SKU_ID
ORDER BY Gross_Profit DESC
LIMIT 10;

SELECT
    Region,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    ROUND(
        SUM(Revenue) * 100 /
        (SELECT SUM(Revenue) FROM supply_chain),
        2
    ) AS Revenue_Percentage
FROM supply_chain
GROUP BY Region
ORDER BY Revenue_Percentage DESC;

SELECT
    Warehouse_ID,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    ROUND(
        SUM(Revenue) * 100 /
        (SELECT SUM(Revenue) FROM supply_chain),
        2
    ) AS Revenue_Percentage
FROM supply_chain
GROUP BY Warehouse_ID
ORDER BY Revenue_Percentage DESC;

SELECT
    Supplier_ID,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    ROUND(
        SUM(Revenue) * 100 /
        (SELECT SUM(Revenue) FROM supply_chain),
        2
    ) AS Revenue_Percentage
FROM supply_chain
GROUP BY Supplier_ID
ORDER BY Revenue_Percentage DESC;

SELECT
    SKU_ID,
    Warehouse_ID,
    Inventory_Level,
    Reorder_Point
FROM supply_chain
WHERE Inventory_Level < Reorder_Point
ORDER BY Inventory_Level ASC
LIMIT 20;

SELECT
    COUNT(*) AS Records_Below_Reorder_Point
FROM supply_chain
WHERE Inventory_Level < Reorder_Point;

SELECT
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM supply_chain),
        2
    ) AS Below_Reorder_Percentage
FROM supply_chain
WHERE Inventory_Level < Reorder_Point;

SELECT
    Warehouse_ID,
    COUNT(*) AS Low_Inventory_Records
FROM supply_chain
WHERE Inventory_Level < Reorder_Point
GROUP BY Warehouse_ID
ORDER BY Low_Inventory_Records DESC;

SELECT
    Region,
    COUNT(*) AS Low_Inventory_Records
FROM supply_chain
WHERE Inventory_Level < Reorder_Point
GROUP BY Region
ORDER BY Low_Inventory_Records DESC;

SELECT
    Supplier_ID,
    AVG(Order_Quantity) AS Average_Order_Quantity,
    SUM(Order_Quantity) AS Total_Order_Quantity
FROM supply_chain
GROUP BY Supplier_ID
ORDER BY Average_Order_Quantity DESC;

SELECT
    Region,
    ROUND(SUM(Demand_Forecast), 2) AS Total_Forecast,
    SUM(Units_Sold) AS Total_Actual_Sales,
    ROUND(SUM(Demand_Forecast) - SUM(Units_Sold), 2) AS Forecast_Difference
FROM supply_chain
GROUP BY Region
ORDER BY Region;

SELECT
    MONTH(Date) AS Sales_Month,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    ROUND(SUM(Units_Sold * Unit_Cost), 2) AS Total_Cost,
    ROUND(SUM(Revenue) - SUM(Units_Sold * Unit_Cost), 2) AS Gross_Profit
FROM supply_chain
GROUP BY MONTH(Date)
ORDER BY Sales_Month;

SELECT
    SKU_ID,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    ROUND(SUM(Units_Sold * Unit_Cost), 2) AS Total_Cost,
    ROUND(SUM(Revenue) - SUM(Units_Sold * Unit_Cost), 2) AS Gross_Profit
FROM supply_chain
GROUP BY SKU_ID
ORDER BY Gross_Profit DESC
LIMIT 10;

SELECT
    COUNT(*) AS Total_Records,
    SUM(Units_Sold) AS Total_Units_Sold,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    ROUND(SUM(Units_Sold * Unit_Cost), 2) AS Total_Cost,
    ROUND(SUM(Revenue) - SUM(Units_Sold * Unit_Cost), 2) AS Gross_Profit,
    ROUND(
        (SUM(Revenue) - SUM(Units_Sold * Unit_Cost))
        / SUM(Revenue) * 100, 2
    ) AS Profit_Margin,
    ROUND(AVG(Inventory_Level), 2) AS Average_Inventory,
    ROUND(AVG(Supplier_Lead_Time), 2) AS Average_Lead_Time,
    SUM(CASE WHEN Inventory_Level < Reorder_Point THEN 1 ELSE 0 END)
        AS Below_Reorder_Records,
    SUM(CASE WHEN Order_Quantity = 0 THEN 1 ELSE 0 END)
        AS Zero_Order_Records
FROM supply_chain;