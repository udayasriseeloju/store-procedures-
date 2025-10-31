
CREATE DATABASE InventoryDB;
GO


USE InventoryDB;
GO

CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName NVARCHAR(100) NOT NULL,
    Category NVARCHAR(50),
    UnitPrice DECIMAL(10,2),
    StockQty INT DEFAULT 0,
    CreatedDate DATETIME DEFAULT GETDATE()
);
GO

CREATE PROCEDURE AddProduct
    @ProductName NVARCHAR(100),
    @Category NVARCHAR(50),
    @UnitPrice DECIMAL(10,2),
    @StockQty INT
AS
BEGIN
    INSERT INTO Products (ProductName, Category, UnitPrice, StockQty)
    VALUES (@ProductName, @Category, @UnitPrice, @StockQty);

    PRINT 
END;
GO

CREATE PROCEDURE UpdateStock
    @ProductID INT,
    @ChangeInQty INT
AS
BEGIN
    UPDATE Products
    SET StockQty = StockQty + @ChangeInQty
    WHERE ProductID = @ProductID;

    IF @@ROWCOUNT = 0
        PRINT 
    ELSE
        PRINT 
END;
GO

CREATE PROCEDURE CheckStock
    @ProductID INT,
    @ProductName NVARCHAR(100) OUTPUT,
    @StockQty INT OUTPUT
AS
BEGIN
    SELECT 
        @ProductName = ProductName,
        @StockQty = StockQty
    FROM Products
    WHERE ProductID = @ProductID;

    IF @ProductName IS NULL
        PRINT 
    ELSE
        PRINT 
END;
GO

EXEC AddProduct 'Laptop', 'Electronics', 60000.00, 10;
EXEC AddProduct 'Mouse', 'Accessories', 800.00, 50;
EXEC AddProduct 'Keyboard', 'Accessories', 1200.00, 30;
EXEC Addproduct 'cpu','accessories',13000.00,40;
EXEC Addproduct 'monitor','Accessories',50000.00,50;


SELECT * FROM Products;

EXEC UpdateStock @ProductID = 1, @ChangeInQty = 5; 

DECLARE @PName NVARCHAR(100);
DECLARE @Qty INT;

EXEC CheckStock @ProductID = 1, @ProductName = @PName OUTPUT, @StockQty = @Qty OUTPUT;
PRINT 'Product: ' + @PName + ' | Stock: ' + CAST(@Qty AS NVARCHAR);


SELECT * FROM Products;
GO
