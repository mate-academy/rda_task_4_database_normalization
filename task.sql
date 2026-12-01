-- Create database and tables
DROP DATABASE IF EXISTS ShopDB;
CREATE DATABASE ShopDB;
USE ShopDB;

CREATE TABLE Countries (
    ID INT,
    Name VARCHAR(50),
    PRIMARY KEY (ID)
);

CREATE TABLE Warehouses (
    ID INT,
    WarehouseName VARCHAR(50),
    City VARCHAR(50),
    Street VARCHAR(50),
    CountryID INT,
    FOREIGN KEY (CountryID) REFERENCES Countries(ID) ON DELETE NO ACTION,
    PRIMARY KEY (ID)
);

CREATE TABLE Products (
    ID INT,
    ProductName VARCHAR(50),
    PRIMARY KEY (ID)
);

CREATE TABLE ProductInventory (
    ID INT,
    ProductID INT,
    WarehouseAmount INT,
    WarehouseID INT,
    FOREIGN KEY (WarehouseID) REFERENCES Warehouses(ID),
    FOREIGN KEY (ProductID) REFERENCES Products(ID),
    PRIMARY KEY (ID),
    UNIQUE (ProductID, WarehouseID)
);

-- Populate test data

-- Populate Countries
INSERT INTO Countries (ID, Name)
VALUES (1, 'Country1');

INSERT INTO Countries (ID, Name)
VALUES (2, 'Country2');


-- Populate Warehouses
INSERT INTO Warehouses (ID, WarehouseName, City, Street, CountryID)
VALUES (1, 'Warehouse-1', 'City-1', 'Street-1', 1);

INSERT INTO Warehouses (ID, WarehouseName, City, Street, CountryID)
VALUES (2, 'Warehouse-2', 'City-2', 'Street-2', 2);


-- Populate Products
INSERT INTO Products (ID, ProductName)
VALUES (1, 'AwersomeProduct');


-- Populate ProductInventory
INSERT INTO ProductInventory (ID, ProductID, WarehouseAmount, WarehouseID)
VALUES (1, 1, 2, 1);

INSERT INTO ProductInventory (ID, ProductID, WarehouseAmount, WarehouseID)
VALUES (2, 1, 5, 2);