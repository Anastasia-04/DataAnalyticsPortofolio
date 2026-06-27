CREATE DATABASE supply_chain_analysis;
USE supply_chain_analysis;

SELECT * FROM supplychain;

-- CHECK FOR MISSING VALUES
SELECT * FROM supplychain
WHERE `Product type` IS NULL 
OR Price IS NULL 
OR `Revenue generated` IS NULL;

-- TOTAL REVENUE
SELECT ROUND(SUM(`Revenue generated`),2) AS Total_Revenue
FROM supplychain;

-- TOTAL PRODUCTS SOLD
SELECT SUM(`Number of products sold`) AS Products_Sold
FROM supplychain;

-- AVERAGE PRODUCT PRICE
SELECT ROUND(AVG(Price),2) AS Average_Price
FROM supplychain;

-- REVENUE BY PRODUCT CATEGORY
SELECT `Product type`, ROUND(SUM(`Revenue generated`),2) AS Revenue
FROM supplychain
GROUP BY `Product type`
ORDER BY Revenue DESC;

-- PRODUCTS SOLD BY CATEGORY
SELECT `Product type`, SUM(`Number of products sold`) AS Products_Sold
FROM supplychain
GROUP BY `Product type`
ORDER BY Products_Sold DESC;

-- AVERAGE PRICE BY CATEGORY
SELECT `Product type`, ROUND(AVG(Price),2) AS Average_Price
FROM supplychain
GROUP BY `Product type`
ORDER BY Average_Price DESC;

-- INVENTORY LEVELS BY PRODUCT CATEGORY
SELECT `Product type`, ROUND(AVG(`Stock levels`),0) AS Average_Stock
FROM supplychain
GROUP BY `Product type`
ORDER BY Average_Stock DESC;

-- REVENUE BY SUPPLIER
SELECT `Supplier name`, ROUND(SUM(`Revenue generated`),2) AS Revenue
FROM supplychain
GROUP BY `Supplier name`
ORDER BY Revenue DESC;

-- SUPPLIER LEAD TIME
SELECT `Supplier name`, ROUND(AVG(`Lead time`),1) AS Average_Lead_Time
FROM supplychain
GROUP BY `Supplier name`
ORDER BY Average_Lead_Time;

-- MANUFACTURING COST BY PRODUCT CATEGORY
SELECT `Product type`, ROUND(AVG(`Manufacturing costs`),2) AS Avg_Manufacturing_Cost
FROM supplychain
GROUP BY `Product type`
ORDER BY Avg_Manufacturing_Cost DESC;

-- MANUFACTURING LEAD TIME
SELECT `Product type`, ROUND(AVG(`Manufacturing lead time`),1) AS Manufacturing_Lead_Time
FROM supplychain
GROUP BY `Product type`
ORDER BY Manufacturing_Lead_Time DESC;

-- QUALITY INSPECTION RESULTS
SELECT `Inspection results`, COUNT(*) AS Total
FROM supplychain
GROUP BY `Inspection results`;

-- DEFECT RATE BY PRODUCT TYPE
SELECT `Product type`, ROUND(AVG(`Defect rates`),2) AS Average_Defect_Rate
FROM supplychain
GROUP BY `Product type`
ORDER BY Average_Defect_Rate DESC;

-- SHIPPING COST BY CARRIER
SELECT `Shipping carriers`, ROUND(AVG(`Shipping costs`),2) AS Average_Shipping_Cost
FROM supplychain
GROUP BY `Shipping carriers`
ORDER BY Average_Shipping_Cost DESC;

-- TRANSPORTATION MODE USAGE
SELECT `Transportation modes`, COUNT(*) AS Shipments
FROM supplychain
GROUP BY `Transportation modes`
ORDER BY Shipments DESC;

-- SHIPPING TIME BY TRANSPORTATION MODE
SELECT `Transportation modes`, ROUND(AVG(`Shipping times`),2) AS Average_Shipping_Time
FROM supplychain
GROUP BY `Transportation modes`
ORDER BY Average_Shipping_Time;

-- REVENUE BY LOCATION
SELECT Location, ROUND(SUM(`Revenue generated`),2) AS Revenue
FROM supplychain
GROUP BY Location
ORDER BY Revenue DESC;

-- ROUTE COST ANALYSIS
SELECT Routes, ROUND(AVG(Costs),2) AS Average_Cost
FROM supplychain
GROUP BY Routes
ORDER BY Average_Cost DESC;

-- CUSTOMER GENDER DISTRIBUTION
SELECT `Customer demographics`, COUNT(*) AS Customers
FROM supplychain
GROUP BY `Customer demographics`;

-- ESTIMATED PROFIT BY PRODUCT TYPE
SELECT `Product type`, ROUND(SUM(`Revenue generated`)-SUM(`Manufacturing costs`),2) AS Estimated_Profit
FROM supplychain
GROUP BY `Product type`
ORDER BY Estimated_Profit DESC;
