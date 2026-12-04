-- ============================================================================
-- EstateX Real Estate Portal - SQL Server Schema & Seed Data
-- Run this script inside Visual Studio Server Explorer -> EstateXDB.mdf
-- ============================================================================

IF OBJECT_ID('VisitRequests', 'U') IS NOT NULL DROP TABLE VisitRequests;
IF OBJECT_ID('Properties', 'U') IS NOT NULL DROP TABLE Properties;
IF OBJECT_ID('Categories', 'U') IS NOT NULL DROP TABLE Categories;
IF OBJECT_ID('Users', 'U') IS NOT NULL DROP TABLE Users;
IF OBJECT_ID('Admins', 'U') IS NOT NULL DROP TABLE Admins;
IF OBJECT_ID('SiteSettings', 'U') IS NOT NULL DROP TABLE SiteSettings;
GO

-- 1. Admins Table
CREATE TABLE Admins (
    AdminId INT IDENTITY(1,1) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(150) NOT NULL UNIQUE,
    Phone VARCHAR(20) NOT NULL,
    PasswordHash VARCHAR(255) NOT NULL,
    Role VARCHAR(50) DEFAULT 'Super Administrator',
    AvatarUrl VARCHAR(255) NULL,
    UpdatedAt DATETIME DEFAULT GETDATE()
);
GO

-- 2. Users Table
CREATE TABLE Users (
    UserId INT IDENTITY(1,1) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(150) NOT NULL UNIQUE,
    Phone VARCHAR(20) NOT NULL,
    PasswordHash VARCHAR(255) NOT NULL,
    Status VARCHAR(20) DEFAULT 'Active',
    CreatedAt DATETIME DEFAULT GETDATE()
);
GO

-- 3. Categories Table
CREATE TABLE Categories (
    CategoryId INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL UNIQUE,
    Description VARCHAR(255) NOT NULL,
    CreatedAt DATETIME DEFAULT GETDATE()
);
GO

-- 4. Properties Table (Includes ImageUrl column)
CREATE TABLE Properties (
    PropertyId INT IDENTITY(1,1) PRIMARY KEY,
    Title VARCHAR(150) NOT NULL,
    CategoryId INT NOT NULL REFERENCES Categories(CategoryId),
    Price DECIMAL(18,2) NOT NULL,
    Location VARCHAR(200) NOT NULL,
    ImageUrl VARCHAR(255) NULL,
    ListingType VARCHAR(20) DEFAULT 'Sale',
    Status VARCHAR(20) DEFAULT 'Published',
    CreatedAt DATETIME DEFAULT GETDATE()
);
GO

-- 5. VisitRequests Table
CREATE TABLE VisitRequests (
    VisitId INT IDENTITY(1,1) PRIMARY KEY,
    UserId INT NOT NULL REFERENCES Users(UserId) ON DELETE CASCADE,
    PropertyId INT NOT NULL REFERENCES Properties(PropertyId) ON DELETE CASCADE,
    VisitDateTime DATETIME NOT NULL,
    Status VARCHAR(20) DEFAULT 'Pending',
    AssignedAgent VARCHAR(100) NULL,
    Notes VARCHAR(500) NULL,
    CreatedAt DATETIME DEFAULT GETDATE()
);
GO

-- 6. SiteSettings Table
CREATE TABLE SiteSettings (
    SettingId INT IDENTITY(1,1) PRIMARY KEY,
    AppName VARCHAR(100) DEFAULT 'EstateX',
    SupportEmail VARCHAR(150) NOT NULL,
    ContactNumber VARCHAR(20) NOT NULL,
    UpdatedAt DATETIME DEFAULT GETDATE()
);
GO

-- ============================================================================
-- Seed Initial Data
-- ============================================================================
INSERT INTO Admins (FullName, Email, Phone, PasswordHash, Role)
VALUES ('Bhargav Admin', 'admin@estatex.com', '+91 9106536420', 'admin123', 'Super Administrator');

INSERT INTO SiteSettings (AppName, SupportEmail, ContactNumber)
VALUES ('EstateX', 'support@estatex.com', '+91 9106536420');

INSERT INTO Categories (CategoryName, Description) VALUES
('Apartment', 'Modern multi-story residential flats and penthouses.'),
('Villa', 'Luxury independent villas with private gardens and pools.'),
('Office', 'Commercial office spaces and corporate hubs.'),
('Plot', 'Residential and commercial open land parcels.');

INSERT INTO Users (FullName, Email, Phone, PasswordHash, Status) VALUES
('Rohan Mehta', 'rohan@example.com', '+91 9876543210', 'user123', 'Active'),
('Priya Sharma', 'priya@example.com', '+91 9825012345', 'user123', 'Active'),
('Amit Patel', 'amit@example.com', '+91 9712345678', 'user123', 'Blocked');

INSERT INTO Properties (Title, CategoryId, Price, Location, ImageUrl, ListingType, Status) VALUES
('Sunset Boulevard Estate', 2, 4250000.00, 'Mumbai, Maharashtra', 'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=600', 'Sale', 'Published'),
('Skyline Penthouse', 1, 2850000.00, 'Pune, Maharashtra', 'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=600', 'Sale', 'Published'),
('Palm Courtyard Villa', 2, 5100000.00, 'Ahmedabad, Gujarat', 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=600', 'Sale', 'Published'),
('Urban Minimalist Row', 1, 1950000.00, 'Rajkot, Gujarat', 'https://images.unsplash.com/photo-1600566753376-12c8ab7fb75b?w=600', 'Rent', 'Pending');

INSERT INTO VisitRequests (UserId, PropertyId, VisitDateTime, Status, AssignedAgent, Notes) VALUES
(1, 1, DATEADD(day, 2, GETDATE()), 'Pending', NULL, 'Interested in morning slot around 11 AM.'),
(2, 2, DATEADD(day, 3, GETDATE()), 'Approved', 'Vikram Desai', 'Client requested parking space inspection.'),
(1, 3, DATEADD(day, -1, GETDATE()), 'Rejected', NULL, 'Property currently under offer.');
GO
