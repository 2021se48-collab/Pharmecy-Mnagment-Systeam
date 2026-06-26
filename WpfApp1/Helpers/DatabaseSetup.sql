-- Create Database
CREATE DATABASE MedicalShopDB;
GO

USE MedicalShopDB;
GO

-- Users Table
CREATE TABLE Users (
  UserID INT PRIMARY KEY IDENTITY,
  FullName NVARCHAR(100),
  Username NVARCHAR(50) UNIQUE NOT NULL,
  PasswordHash NVARCHAR(256) NOT NULL,
  Role NVARCHAR(20) CHECK (Role IN ('Admin','Pharmacist','Cashier')),
  IsActive BIT DEFAULT 1,
  CreatedAt DATETIME DEFAULT GETDATE()
);
GO

-- Categories Table
CREATE TABLE Categories (
  CategoryID INT PRIMARY KEY IDENTITY,
  CategoryName NVARCHAR(100) NOT NULL,
  Description NVARCHAR(255)
);
GO

-- Medicines Table
CREATE TABLE Medicines (
  MedicineID INT PRIMARY KEY IDENTITY,
  MedicineName NVARCHAR(150) NOT NULL,
  CategoryID INT FOREIGN KEY REFERENCES Categories(CategoryID),
  BatchNumber NVARCHAR(50),
  Manufacturer NVARCHAR(100),
  PurchasePrice DECIMAL(10,2),
  SalePrice DECIMAL(10,2) NOT NULL,
  StockQuantity INT DEFAULT 0,
  MinStockLevel INT DEFAULT 10,
  ExpiryDate DATE NOT NULL,
  Description NVARCHAR(255),
  IsActive BIT DEFAULT 1,
  AddedDate DATETIME DEFAULT GETDATE()
);
GO

-- Sales Table
CREATE TABLE Sales (
  SaleID INT PRIMARY KEY IDENTITY,
  InvoiceNumber NVARCHAR(50) UNIQUE,
  CashierID INT FOREIGN KEY REFERENCES Users(UserID),
  SaleDate DATETIME DEFAULT GETDATE(),
  TotalAmount DECIMAL(10,2),
  Discount DECIMAL(10,2) DEFAULT 0,
  NetAmount DECIMAL(10,2),
  PaymentMethod NVARCHAR(20)
);
GO

-- SaleItems Table
CREATE TABLE SaleItems (
  SaleItemID INT PRIMARY KEY IDENTITY,
  SaleID INT FOREIGN KEY REFERENCES Sales(SaleID),
  MedicineID INT FOREIGN KEY REFERENCES Medicines(MedicineID),
  Quantity INT,
  UnitPrice DECIMAL(10,2),
  TotalPrice DECIMAL(10,2)
);
GO

-- StockAlerts Table
CREATE TABLE StockAlerts (
  AlertID INT PRIMARY KEY IDENTITY,
  MedicineID INT FOREIGN KEY REFERENCES Medicines(MedicineID),
  AlertType NVARCHAR(50),
  AlertDate DATETIME DEFAULT GETDATE(),
  IsResolved BIT DEFAULT 0
);
GO

-- Sample Data: Categories
INSERT INTO Categories (CategoryName, Description) VALUES
('Antibiotics', 'Medicines that kill bacteria'),
('Painkillers', 'Pain relief medicines'),
('Vitamins', 'Vitamin and mineral supplements'),
('Syrups', 'Liquid medicines'),
('Injections', 'Injectable medicines');
GO

-- Sample Data: Users (passwords are SHA256 hashed)
-- admin123   = 240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9
-- pharma123  = ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f  
-- cash123    = 9b8769a4a742959a2d0298c36fb70623f2a2d34a77dce15be09c11a34a4e3c42
INSERT INTO Users (FullName, Username, PasswordHash, Role) VALUES
('Administrator', 'admin', '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9', 'Admin'),
('Dr. Pharma', 'pharma', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', 'Pharmacist'),
('Cash User', 'cashier', '9b8769a4a742959a2d0298c36fb70623f2a2d34a77dce15be09c11a34a4e3c42', 'Cashier');
GO

-- Sample Data: Medicines (varied expiry dates)
INSERT INTO Medicines (MedicineName, CategoryID, BatchNumber, Manufacturer, PurchasePrice, SalePrice, StockQuantity, MinStockLevel, ExpiryDate) VALUES
('Amoxicillin 500mg', 1, 'B001', 'PharmaCo', 50, 80, 100, 10, '2027-06-01'),
('Ciprofloxacin 250mg', 1, 'B002', 'MediCorp', 60, 95, 5, 10, '2026-08-15'),
('Paracetamol 500mg', 2, 'B003', 'HealthPlus', 10, 20, 200, 20, '2027-12-01'),
('Ibuprofen 400mg', 2, 'B004', 'PharmaCo', 15, 30, 3, 10, '2024-01-01'),
('Vitamin C 1000mg', 3, 'B005', 'VitaLife', 25, 45, 150, 15, '2027-09-01'),
('Vitamin D3', 3, 'B006', 'VitaLife', 30, 55, 0, 10, '2026-07-01'),
('Multivitamin Tablets', 3, 'B007', 'HealthPlus', 40, 70, 80, 10, '2025-11-01'),
('Cough Syrup 100ml', 4, 'B008', 'MediCorp', 35, 60, 45, 10, '2026-05-20'),
('Antacid Syrup', 4, 'B009', 'PharmaCo', 20, 40, 8, 10, '2026-06-01'),
('Iron Injection', 5, 'B010', 'InjectPro', 100, 150, 2, 5, '2024-03-01'),
('Insulin 100IU', 5, 'B011', 'DiabCare', 200, 280, 30, 10, '2027-01-01'),
('Metformin 500mg', 1, 'B012', 'PharmaCo', 12, 25, 120, 20, '2027-08-01'),
('Omeprazole 20mg', 2, 'B013', 'MediCorp', 18, 35, 90, 15, '2026-10-01'),
('Aspirin 75mg', 2, 'B014', 'HealthPlus', 8, 18, 7, 10, '2026-12-01'),
('Cetirizine 10mg', 2, 'B015', 'PharmaCo', 10, 22, 60, 10, '2027-03-01'),
('Zinc Syrup', 4, 'B016', 'VitaLife', 22, 42, 0, 5, '2025-08-01'),
('Calcium Tablets', 3, 'B017', 'VitaLife', 28, 50, 40, 10, '2027-06-01'),
('Dexamethasone Inj', 5, 'B018', 'InjectPro', 80, 120, 15, 5, '2026-04-10'),
('Azithromycin 500mg', 1, 'B019', 'MediCorp', 70, 110, 55, 10, '2027-05-01'),
('Pantoprazole 40mg', 2, 'B020', 'PharmaCo', 22, 40, 75, 10, '2027-07-01');
GO