--Total Revenue
SELECT SUM(TotalAmount) AS TotalRevenue
FROM Orders;


--Total Orders
SELECT COUNT(*) AS TotalOrders
FROM Orders;

--Average Order Value
SELECT AVG(TotalAmount) AS AvgOrderValue
FROM Orders;


--Top 10 Customers
SELECT TOP 10
c.CustomerName,
SUM(o.TotalAmount) AS TotalSpent
FROM Customers c
JOIN Orders o
ON c.CustomerID=o.CustomerID
GROUP BY c.CustomerName
ORDER BY TotalSpent DESC;

--Revenue by City
SELECT
c.City,
SUM(o.TotalAmount) AS Revenue
FROM Customers c
JOIN Orders o
ON c.CustomerID=o.CustomerID
GROUP BY c.City
ORDER BY Revenue DESC;

--Monthly Revenue
SELECT
MONTH(OrderDate) AS MonthNo,
SUM(TotalAmount) AS Revenue
FROM Orders
GROUP BY MONTH(OrderDate);

--Rank Customers 
SELECT
c.CustomerName,
SUM(o.TotalAmount) AS Spending,

RANK() OVER(
ORDER BY SUM(o.TotalAmount) DESC
) AS Ranking

FROM Customers c
JOIN Orders o
ON c.CustomerID=o.CustomerID

GROUP BY c.CustomerName;

--Running Revenue
SELECT
OrderDate,
TotalAmount,

SUM(TotalAmount)
OVER(
ORDER BY OrderDate
) AS RunningRevenue

FROM Orders;

--Customers Above Average Spending
SELECT *
FROM Orders

WHERE TotalAmount >
(
SELECT AVG(TotalAmount)
FROM Orders
);

--Query Optimization
CREATE INDEX idx_customer
ON Orders(CustomerID);

CREATE INDEX idx_orderdate
ON Orders(OrderDate);

CREATE INDEX idx_paymentstatus
ON Payments(PaymentStatus);