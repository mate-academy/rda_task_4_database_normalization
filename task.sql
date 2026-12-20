-- Create database and tables

CREATE DATABASE ShopDB;
USE ShopDB;

CREATE TABLE Countries (
    ID INT,
    Name VARCHAR(50),
    PRIMARY KEY (ID)
);

CREATE TABLE Warehouses (
    ID INT AUTO_INCREMENT,
    Name VARCHAR(50) NOT NULL,
    Address VARCHAR(50) NOT NULL,
    CountryID INT NOT NULL,
    FOREIGN KEY (CountryID) REFERENCES Countries(ID) ON DELETE RESTRICT,
    PRIMARY KEY (ID)
);

CREATE TABLE Products (
    ID INT AUTO_INCREMENT,
    Name VARCHAR(50) NOT NULL,
    PRIMARY KEY (ID)
);

CREATE TABLE ProductInventory (
    ID INT,
    ProductID INT NOT NULL,
    WarehouseID INT NOT NULL,
    WarehouseAmount INT NOT NULL DEFAULT 0,
    FOREIGN KEY (ProductID) REFERENCES Products(ID) ON DELETE RESTRICT,
    FOREIGN KEY (WarehouseID) REFERENCES Warehouses(ID) ON DELETE RESTRICT,
    PRIMARY KEY (ID)
);

-- Populate test data

INSERT INTO Countries (ID,Name)
	VALUES (1, 'Country1');
INSERT INTO Countries (ID,Name)
	VALUES (2, 'Country2');
    
INSERT INTO Warehouses (Name,Address,CountryID)
    VALUES ('Warehouse-1', 'City-1, Street-1', 1);
INSERT INTO Warehouses (Name,Address,CountryID)
    VALUES ('Warehouse-2', 'City-2, Street-2', 2);

INSERT INTO Products (ID,Name)
    VALUES (1, 'AwersomeProduct');

INSERT INTO ProductInventory (ID,ProductID,WarehouseID,WarehouseAmount)
    VALUES (1, 1, 1, 2);
INSERT INTO ProductInventory (ID,ProductID,WarehouseID,WarehouseAmount)
    VALUES (2, 1, 2, 5);
