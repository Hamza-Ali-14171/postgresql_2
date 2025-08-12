-- 1. Customers
CREATE TABLE Customers (
    CustomerID SERIAL PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50),
    State VARCHAR(50),
    JoinDate DATE
);

INSERT INTO Customers (CustomerName, City, State, JoinDate) VALUES
('John Doe', 'New York', 'NY', '2022-01-15'),
('Jane Smith', 'Los Angeles', 'CA', '2022-03-10'),
('Robert Brown', 'Chicago', 'IL', '2021-12-05'),
('Emily Davis', 'Houston', 'TX', '2021-11-20'),
('Michael Johnson', 'Phoenix', 'AZ', '2022-06-14'),
('Sarah Wilson', 'Philadelphia', 'PA', '2022-02-25'),
('David Lee', 'San Antonio', 'TX', '2021-09-30'),
('Laura Clark', 'San Diego', 'CA', '2021-08-22'),
('James Lewis', 'Dallas', 'TX', '2022-05-19'),
('Linda Hall', 'San Jose', 'CA', '2021-10-12');

-- 2. Cars
CREATE TABLE Cars (
    CarID SERIAL PRIMARY KEY,
    Model VARCHAR(100),
    Brand VARCHAR(50),
    Year INT,
    Price NUMERIC(12, 2),
    Color VARCHAR(30),
    InventoryCount INT
);

INSERT INTO Cars (Model, Brand, Year, Price, Color, InventoryCount) VALUES
('Model S', 'Tesla', 2022, 79999.99, 'Red', 5),
('Civic', 'Honda', 2021, 21999.50, 'Blue', 12),
('Corolla', 'Toyota', 2020, 19999.99, 'White', 10),
('Mustang', 'Ford', 2022, 55999.00, 'Black', 3),
('Accord', 'Honda', 2021, 25999.75, 'Silver', 8),
('Camry', 'Toyota', 2022, 24999.99, 'Grey', 9),
('F-150', 'Ford', 2021, 42999.99, 'Blue', 6),
('Model 3', 'Tesla', 2022, 39999.99, 'White', 4),
('Cherokee', 'Jeep', 2020, 31999.99, 'Green', 5),
('Explorer', 'Ford', 2021, 36999.99, 'Black', 7);

-- 3. Salespersons
CREATE TABLE Salespersons (
    SalespersonID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Department VARCHAR(50),
    HireDate DATE
);

INSERT INTO Salespersons (Name, Department, HireDate) VALUES
('Alice Morgan', 'New Cars', '2020-05-10'),
('Brian Carter', 'Used Cars', '2019-07-15'),
('Catherine Bell', 'Luxury Cars', '2021-03-01'),
('Daniel Evans', 'New Cars', '2018-11-23'),
('Evelyn Foster', 'Used Cars', '2020-09-30'),
('Frank Harris', 'Luxury Cars', '2019-01-14'),
('Grace James', 'New Cars', '2021-06-18'),
('Henry King', 'SUVs', '2018-08-05'),
('Irene Lopez', 'New Cars', '2020-12-12'),
('Jack Miller', 'Used Cars', '2021-04-25');

-- 4. Sales
CREATE TABLE Sales (
    SaleID SERIAL PRIMARY KEY,
    CustomerID INT REFERENCES Customers(CustomerID),
    CarID INT REFERENCES Cars(CarID),
    SaleDate DATE,
    SalePrice NUMERIC(12, 2),
    SalespersonID INT REFERENCES Salespersons(SalespersonID)
);

INSERT INTO Sales (CustomerID, CarID, SaleDate, SalePrice, SalespersonID) VALUES
(1, 1, '2022-02-01', 79999.99, 1),
(2, 2, '2022-04-15', 21999.50, 2),
(3, 3, '2022-01-10', 18999.00, 5),
(4, 4, '2022-03-05', 55999.00, 3),
(5, 5, '2022-06-20', 24999.75, 4),
(6, 6, '2022-05-14', 23999.99, 6),
(7, 7, '2022-07-01', 42999.99, 8),
(8, 8, '2022-02-25', 38999.99, 1),
(9, 9, '2022-06-05', 30999.99, 7),
(10, 10, '2022-08-10', 35999.99, 9);

-- 5. ServiceRecords
CREATE TABLE ServiceRecords (
    RecordID SERIAL PRIMARY KEY,
    CarID INT REFERENCES Cars(CarID),
    ServiceDate DATE,
    ServiceType VARCHAR(50),
    Cost NUMERIC(10, 2),
    TechnicianID INT
);

INSERT INTO ServiceRecords (CarID, ServiceDate, ServiceType, Cost, TechnicianID) VALUES
(1, '2022-07-15', 'Oil Change', 150.00, 101),
(2, '2022-06-10', 'Tire Rotation', 80.00, 102),
(3, '2022-05-12', 'Brake Replacement', 500.00, 103),
(4, '2022-08-01', 'Battery Replacement', 200.00, 104),
(5, '2022-07-20', 'Engine Repair', 1200.00, 105),
(6, '2022-09-05', 'Oil Change', 150.00, 101),
(7, '2022-08-18', 'Transmission Repair', 2200.00, 106),
(8, '2022-10-02', 'Brake Replacement', 550.00, 103),
(9, '2022-09-15', 'Tire Rotation', 85.00, 102),
(10, '2022-11-01', 'Engine Repair', 1300.00, 105);

-- Part 1: Basic Aggregate Functions
-- ● Find the total number of customers in the database.
-- ● Calculate the average sale price of all car sales.
-- ● Find the most expensive car ever sold.
-- ● Determine the total inventory count of all cars in the showroom.
-- ● Find the earliest and most recent sale dates.
-- 1. Total number of customers
SELECT COUNT(*) AS TotalCustomers
FROM Customers;

-- 2. Average sale price of all car sales
SELECT AVG(SalePrice) AS AverageSalePrice
FROM Sales;

-- 3. Most expensive car ever sold
SELECT MAX(SalePrice) AS MostExpensiveSale
FROM Sales;

-- 4. Total inventory count of all cars
SELECT SUM(InventoryCount) AS TotalInventory
FROM Cars;

-- 5. Earliest and most recent sale dates
SELECT MIN(SaleDate) AS EarliestSale,
       MAX(SaleDate) AS LatestSale
FROM Sales;

-- Part 2: GROUP BY Exercises
-- ● Group cars by brand and count how many models each brand has.
-- ● Calculate the total sales amount for each salesperson.
-- ● Find the average sale price for each car model.
-- ● For each service type, find the average service cost.
-- ● Find the count of cars by brand and color combination from the cars table.

-- 1. Count models per brand
SELECT Cars.Brand, COUNT(DISTINCT Cars.Model) AS ModelCount
FROM Cars
GROUP BY Cars.Brand;

-- 2. Total sales amount for each salesperson
SELECT Sales.SalespersonID, Salespersons.Name, SUM(Sales.SalePrice) AS TotalSales
FROM Sales
JOIN Salespersons ON Sales.SalespersonID = Salespersons.SalespersonID
GROUP BY Sales.SalespersonID, Salespersons.Name;

-- 3. Average sale price per car model
SELECT Cars.Model, AVG(Sales.SalePrice) AS AverageModelPrice
FROM Sales
JOIN Cars ON Sales.CarID = Cars.CarID
GROUP BY Cars.Model;

-- 4. Average service cost per service type
SELECT ServiceRecords.ServiceType, AVG(ServiceRecords.Cost) AS AverageCost
FROM ServiceRecords
GROUP BY ServiceRecords.ServiceType;

-- 5. Count of cars by brand and color
SELECT Cars.Brand, Cars.Color, COUNT(*) AS CarCount
FROM Cars
GROUP BY Cars.Brand, Cars.Color;

-- Part 3: HAVING Clause Exercises
-- ● Identify brands that offer more than five different car models.
-- ● List car models that have been sold more than 10 times.
-- ● Find salespersons whose average sale price is greater than 50,000.
-- ● Identify months that had more than 20 sales.
-- ● Find service types where the average cost is greater than 500.

-- 1. Brands with more than five different models
SELECT Brand, COUNT(DISTINCT Model) AS ModelCount
FROM Cars
GROUP BY Brand
HAVING COUNT(DISTINCT Model) > 5;

-- 2. Models sold more than 10 times
SELECT c.Model, COUNT(*) AS SaleCount
FROM Sales s
JOIN Cars c ON s.CarID = c.CarID
GROUP BY c.Model
HAVING COUNT(*) > 10;

-- 3. Salespersons with average sale price > 50,000
SELECT s.SalespersonID, sp.Name, AVG(s.SalePrice) AS AvgSalePrice
FROM Sales s
JOIN Salespersons sp ON s.SalespersonID = sp.SalespersonID
GROUP BY s.SalespersonID, sp.Name
HAVING AVG(s.SalePrice) > 50000;

-- 4. Months with more than 20 sales
SELECT DATE_FORMAT(SaleDate, '%Y-%m') AS SaleMonth, COUNT(*) AS SalesCount
FROM Sales
GROUP BY DATE_FORMAT(SaleDate, '%Y-%m')
HAVING COUNT(*) > 20;

-- 5. Service types with average cost > 500
SELECT ServiceType, AVG(Cost) AS AvgCost
FROM ServiceRecords
GROUP BY ServiceType
HAVING AVG(Cost) > 500;


