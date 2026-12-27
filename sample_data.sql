-- Made-up sample data
USE TechStoreDB;

INSERT INTO Customers VALUES
(1, 'Ali', 'Khan', '0300-0000001'),
(2, 'Shagufta', 'Ahmed', '0300-0000002'),
(3, 'Farkhunda', 'Raza', '0300-0000003'),
(4, 'Ayesha', 'Malik', '0300-0000004'),
(5, 'Bilal', 'Hussain', '0300-0000005');

INSERT INTO Products VALUES
(1, 'Laptop', 80000, 10),
(2, 'Mouse', 1500, 50),
(3, 'Charger', 2500, 30),
(4, 'PS4', 30000, 15),
(5, 'Headphones', 4000, 25);

INSERT INTO Orders VALUES
(1, 1, '2026-03-01'),
(2, 3, '2026-03-02'),
(3, 4, '2026-03-03');

INSERT INTO OrderDetails VALUES
(1, 1, 1, 1, 80000),
(2, 1, 2, 2, 1500),
(3, 2, 3, 1, 2500),
(4, 2, 5, 1, 4000),
(5, 3, 4, 1, 30000);
