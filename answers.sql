-- ==============================================
-- DATABASE DESIGN AND NORMALIZATION ASSIGNMENT
-- Covers: 1NF, 2NF, 3NF
-- ==============================================

-- Clean start (drop tables if they exist)
DROP TABLE IF EXISTS ProductDetail_1NF;
DROP TABLE IF EXISTS OrderProduct;
DROP TABLE IF EXISTS CustomerOrder;
DROP TABLE IF EXISTS Customer;
DROP TABLE IF EXISTS Orders;

-- ==============================================
-- QUESTION 1: Achieving 1NF
-- ==============================================
-- Original problem: "Products" column stored multiple values (comma-separated).
-- Solution: Break them into separate rows with atomic values.

CREATE TABLE ProductDetail_1NF (
    OrderID INT,
    CustomerName VARCHAR(100),
    Product VARCHAR(100)
);

INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product)
VALUES
(101, 'John Doe', 'Laptop'),
(101, 'John Doe', 'Mouse'),
(102, 'Jane Smith', 'Tablet'),
(102, 'Jane Smith', 'Keyboard'),
(102, 'Jane Smith', 'Mouse'),
(103, 'Emily Clark', 'Phone');

-- ==============================================
-- QUESTION 2: Achieving 2NF
-- ==============================================
-- Problem: In OrderDetails (1NF version), CustomerName depends only on OrderID,
-- creating a partial dependency.
-- Solution: Separate Order → Customer mapping from Order → Product mapping.

-- Table to store Orders and their Customers
CREATE TABLE CustomerOrder (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);

-- Table to store Products per Order
CREATE TABLE OrderProduct (
    OrderID INT,
    Product VARCHAR(100),
    Quantity INT,
    PRIMARY KEY (OrderID, Product),
    FOREIGN KEY (OrderID) REFERENCES CustomerOrder(OrderID)
);

-- Insert data into normalized tables
INSERT INTO CustomerOrder (OrderID, CustomerName)
VALUES
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Emily Clark');

INSERT INTO OrderProduct (OrderID, Product, Quantity)
VALUES
(101, 'Laptop', 2),
(101, 'Mouse', 1),
(102, 'Tablet', 3),
(102, 'Keyboard', 1),
(102, 'Mouse', 2),
(103, 'Phone', 1);

-- ==============================================
-- QUESTION 3: Achieving 3NF
-- ==============================================
-- Problem: Suppose CustomerName also determines another attribute
-- (e.g., CustomerAddress). That would be a transitive dependency.
-- 3NF requires removing transitive dependencies.

-- Step 1: Create Customer table (unique customers + their details)
CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100),
    CustomerAddress VARCHAR(200)
);

-- Step 2: Create Orders table (link Orders to Customers)
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

-- Step 3: Recreate OrderProduct as part of full 3NF design
DROP TABLE IF EXISTS OrderProduct; -- recreate with new foreign key
CREATE TABLE OrderProduct (
    OrderID INT,
    Product VARCHAR(100),
    Quantity INT,
    PRIMARY KEY (OrderID, Product),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- Step 4: Insert customer data
INSERT INTO Customer (CustomerName, CustomerAddress)
VALUES
('John Doe', '123 Main St'),
('Jane Smith', '45 Oak Avenue'),
('Emily Clark', '9 River Road');

-- Step 5: Insert orders (linking to customers)
INSERT INTO Orders (OrderID, CustomerID)
VALUES
(101, 1), -- John Doe
(102, 2), -- Jane Smith
(103, 3); -- Emily Clark

-- Step 6: Insert products per order
INSERT INTO OrderProduct (OrderID, Product, Quantity)
VALUES
(101, 'Laptop', 2),
(101, 'Mouse', 1),
(102, 'Tablet', 3),
(102, 'Keyboard', 1),
(102, 'Mouse', 2),
(103, 'Phone', 1);

-- ==============================================
-- END OF ASSIGNMENT
-- ==============================================
