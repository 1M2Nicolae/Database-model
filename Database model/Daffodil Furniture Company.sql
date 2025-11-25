-- First step creating databes named Daffodil Furniture Company 
CREATE DATABASE IF NOT EXISTS Daffodil_Furniture_Company;
USE Daffodil_Furniture_Company;
-- Create a Customer table
CREATE TABLE Customers (
CustomerID INT AUTO_INCREMENT PRIMARY KEY,
First_Name VARCHAR(100) NOT NULL,
Last_Name VARCHAR(100) NOT NULL,
EmailID VARCHAR(255) NOT NULL UNIQUE,
PhoneNo VARCHAR(255) NOT NULL
);

-- Create Office table:
CREATE TABLE Office (
OfficeID INT AUTO_INCREMENT PRIMARY KEY,
Address VARCHAR(255) NOT NULL,
CustomerID INT NOT NULL,
FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID) -- By creating a foreign key is linking Office.CustomerID to Customer.CustomerID
        ON DELETE CASCADE ON UPDATE CASCADE -- delete or updating related offices or customers
);
-- Creating Supplier TABLE
CREATE TABLE Supplier (
    SupplierID INT AUTO_INCREMENT PRIMARY KEY,
    SupplierName VARCHAR(100) NOT NULL,
    Address VARCHAR(255)
);
-- Create table with Product
CREATE TABLE Product (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    BuyPrice DECIMAL(10,2) NOT NULL,
    SellPrice DECIMAL(10,2) NOT NULL,
    SupplierID INT NOT NULL,
    FOREIGN KEY (SupplierID) REFERENCES Supplier(SupplierID) -- ensure that each product is linked to an existing supplier
        ON DELETE RESTRICT ON UPDATE CASCADE -- if a product exist prevent deleting supplier and automatically update supplier ID if change
);
-- Create Warehause TABLE
CREATE TABLE Warehouse (
    WarehouseID INT AUTO_INCREMENT PRIMARY KEY,
    Address VARCHAR(255) NOT NULL
);
-- Creating a Stock TABLE
CREATE TABLE Stock (
    WarehouseID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT DEFAULT 0,
    PRIMARY KEY (WarehouseID, ProductID),
    FOREIGN KEY (WarehouseID) REFERENCES Warehouse(WarehouseID) -- reference to warehouse table
        ON DELETE CASCADE ON UPDATE CASCADE,  -- if a row is deleted from warehouse, that coresponding row is deleted also in stock that reference warehouse
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID)   -- reference to product table   
        ON DELETE CASCADE ON UPDATE CASCADE -- deleting /updating the Stock rows if Product row changes
);
-- Creating a TABLE for PURCHASE ORDER
CREATE TABLE PurchaseOrder (
    PurchaseOrderID INT AUTO_INCREMENT PRIMARY KEY, -- an unique ID for purchase order
    SupplierID INT NOT NULL,   -- ID of the supplier
    OrderDate DATE NOT NULL, -- date that order was made
    Status ENUM('New', 'On Order', 'Completed', 'Cancelled') DEFAULT 'New', -- these represent the current status for the order
    FOREIGN KEY (SupplierID) REFERENCES Supplier(SupplierID) -- ref supplier table
        ON DELETE RESTRICT ON UPDATE CASCADE -- restriction for delete, cascade update
);
-- Creating a TABLE for PURCHASE ORDER Line
CREATE TABLE PurchaseOrderLine (
    PurchaseOrderID INT NOT NULL, -- ID for purchase order using INTIGER
    ProductID INT NOT NULL, -- product id
    Quantity INT NOT NULL, -- these is the quantity of the product ordered
    UnitPrice DECIMAL(10,2) NOT NULL, -- these is the price per unit
    PRIMARY KEY (PurchaseOrderID, ProductID), -- composite primary key
    FOREIGN KEY (PurchaseOrderID) REFERENCES PurchaseOrder(PurchaseOrderID) -- references the purchaseorder table 
        ON DELETE CASCADE ON UPDATE CASCADE, -- delete or update the line iteams if the purchase order is change
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID) -- references the product table
        ON DELETE RESTRICT ON UPDATE CASCADE -- adding restriction to delete on cascade updates
);
-- Creating a TABLE for SALE ORDER
CREATE TABLE SalesOrder (
    SalesOrderID INT AUTO_INCREMENT PRIMARY KEY, -- allocating an unique id for sales order
    CustomerID INT NOT NULL, -- ID of the Customer
    OrderDate DATE NOT NULL, -- date of the order
    Status ENUM('New', 'Partial Stock Allocated', 'Stock Allocated', 'Dispatched', 'Cancelled') DEFAULT 'New', -- these is the curent status of the order
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID) -- these references the customer table
        ON DELETE RESTRICT ON UPDATE CASCADE -- delete restriction on update cascade
);
-- Creating a TABLE for SALE ORDER LINE
CREATE TABLE SalesOrderLine (
    SalesOrderID INT NOT NULL, -- ID for the sales order
    ProductID INT NOT NULL, -- these is the id of the product
    Quantity INT NOT NULL, -- these is the quantity of the product ordered
    UnitPrice DECIMAL(10,2) NOT NULL, -- price per unit 
    PRIMARY KEY (SalesOrderID, ProductID), -- compsite primary key 
    FOREIGN KEY (SalesOrderID) REFERENCES SalesOrder(SalesOrderID) -- Reference to sales order table
        ON DELETE CASCADE ON UPDATE CASCADE, -- these delete or update line iteams if the sales order are changed
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID) -- References Product Table
        ON DELETE RESTRICT ON UPDATE CASCADE -- restrict to delete
);
-- Creating a Order Line TABLE for both purchases and sales
CREATE TABLE OrderLine (
    OrderLineID INT AUTO_INCREMENT PRIMARY KEY, -- Unique Identifier using PK
    OrderType ENUM('Purchase', 'Sales') NOT NULL, -- Type of order
    OrderID INT NOT NULL, -- References either PurchaseOrder or SalesOrder depending on OrderType
    ProductID INT NOT NULL, -- Product involved
    Quantity INT NOT NULL CHECK (Quantity > 0), -- Quantity must be > 0
    UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0), -- Unit price must be >= 0

    -- Foreign key linking ProductID to Product table
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
        ON DELETE RESTRICT ON UPDATE CASCADE -- Prevent deleting product if it is used in order line
);






