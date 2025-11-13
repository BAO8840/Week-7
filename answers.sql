Answer 1

-- Transforming ProductDetail into 1NF
SELECT 
    OrderID,
    CustomerName,
    TRIM(value) AS Product
FROM ProductDetail
CROSS APPLY STRING_SPLIT(Products, ',');


Answer 2

-- Table containing only order-level information
SELECT DISTINCT
    OrderID,
    CustomerName
INTO Orders
FROM OrderDetails;

-- Table containing product-level information
SELECT 
    OrderID,
    Product,
    Quantity
INTO OrderItems
FROM OrderDetails;
