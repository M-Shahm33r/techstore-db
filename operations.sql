USE TechStoreDB;

-- Change a product's price. Existing order lines keep the price that was paid.
UPDATE Products SET Price = 2800 WHERE ProductID = 3;

-- Cancel an order. ON DELETE CASCADE removes its order lines too.
DELETE FROM Orders WHERE OrderID = 1;

-- Place a new order with two products
INSERT INTO Orders VALUES (4, 4, '2026-03-05');
INSERT INTO OrderDetails VALUES
(6, 4, 1, 1, 80000),
(7, 4, 5, 2, 4000);

-- Products bought by customer 3
SELECT p.ProductName, od.Quantity
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
WHERE o.CustomerID = 3;
