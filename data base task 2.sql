CREATE DATABASE FoodDeliveryDB;
GO

USE FoodDeliveryDB;
GO


CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    Phone VARCHAR(20)
);


CREATE TABLE Restaurants (
    RestaurantID INT PRIMARY KEY,
    RestaurantName VARCHAR(50),
    Address VARCHAR(100)
);




CREATE TABLE MenuItems (
    ItemID INT PRIMARY KEY,
    RestaurantID INT,
    ItemName VARCHAR(50),
    Price DECIMAL(10,2),

    FOREIGN KEY (RestaurantID)
    REFERENCES Restaurants(RestaurantID)
);




CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    RestaurantID INT,
    ItemID INT,
    Quantity INT,
    Status VARCHAR(30),

    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID),

    FOREIGN KEY (RestaurantID)
    REFERENCES Restaurants(RestaurantID),

    FOREIGN KEY (ItemID)
    REFERENCES MenuItems(ItemID)
);




INSERT INTO Customers VALUES
(1, 'Ahmad', '0791111111'),
(2, 'Sara', '0792222222'),
(3, 'Omar', '0793333333');

INSERT INTO Restaurants VALUES
(1, 'Burger House', 'Amman'),
(2, 'Pizza Time', 'Irbid');




INSERT INTO MenuItems VALUES
(1, 1, 'Burger', 5.00),
(2, 1, 'French Fries', 2.00),
(3, 2, 'Pizza', 8.00);



INSERT INTO Orders VALUES
(1, 1, 1, 1, 2, 'Delivered'),
(2, 2, 2, 3, 1, 'Pending'),
(3, 3, 1, 2, 3, 'Preparing');

SELECT * FROM Customers;

 * FROM RestaurSELECTants;

SELECT * FROM MenuItems;


SELECT
    Orders.OrderID,
    Customers.CustomerName,
    Orders.Quantity,
    Orders.Status
FROM Orders
INNER JOIN Customers
ON Orders.CustomerID = Customers.CustomerID;



SELECT
    Orders.OrderID,
    Restaurants.RestaurantName,
    Orders.Status
FROM Orders
INNER JOIN Restaurants
ON Orders.RestaurantID = Restaurants.RestaurantID;






SELECT
    Orders.OrderID,
    MenuItems.ItemName,
    Orders.Quantity,
    MenuItems.Price,
    Orders.Quantity * MenuItems.Price AS TotalPrice
FROM Orders
INNER JOIN MenuItems
ON Orders.ItemID = MenuItems.ItemID;







