/* =====================================================================
   Silver Fox: new tables for bookings, orders, specials, menu options
   and staff logins.

   Safe to run more than once: each table is only created if it doesn't
   exist yet, and the dining tables are only added if they're missing.
   Run this in SQL Server Management Studio (SSMS) against SilverFoxDb.
   ===================================================================== */
USE SilverFoxDb;
GO

/* ---------- Menu item options ----------
   Size  = changes the price (e.g. 200g Sirloin R109 / 300g Rump R139)
   Choice = no price change (e.g. Grilled / Fried)                      */
IF OBJECT_ID(N'dbo.MenuItemOptions', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.MenuItemOptions (
        OptionId    INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_MenuItemOptions PRIMARY KEY,
        ItemId      INT            NOT NULL,
        OptionType  NVARCHAR(10)   NOT NULL,   -- 'Size' or 'Choice'
        Label       NVARCHAR(100)  NOT NULL,
        Price       DECIMAL(10,2)  NULL,       -- only used for 'Size'
        SortOrder   INT            NOT NULL CONSTRAINT DF_MenuItemOptions_SortOrder DEFAULT (0),
        CONSTRAINT FK_MenuItemOptions_MenuItems FOREIGN KEY (ItemId)
            REFERENCES dbo.MenuItems (ItemId) ON DELETE CASCADE,
        CONSTRAINT CK_MenuItemOptions_Type CHECK (OptionType IN (N'Size', N'Choice'))
    );
    CREATE INDEX IX_MenuItemOptions_ItemId ON dbo.MenuItemOptions (ItemId);
END
GO

/* ---------- Daily specials ---------- */
IF OBJECT_ID(N'dbo.Specials', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Specials (
        SpecialId   INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Specials PRIMARY KEY,
        Title       NVARCHAR(150)  NOT NULL,
        Description NVARCHAR(300)  NULL,
        PriceText   NVARCHAR(50)   NULL,       -- e.g. 'R99' or '2 for R150'
        StartDate   DATE           NOT NULL,
        EndDate     DATE           NOT NULL,
        IsActive    BIT            NOT NULL CONSTRAINT DF_Specials_IsActive DEFAULT (1),
        CreatedAt   DATETIME2      NOT NULL CONSTRAINT DF_Specials_CreatedAt DEFAULT (SYSUTCDATETIME())
    );
END
GO

/* ---------- The tables in the restaurant ---------- */
IF OBJECT_ID(N'dbo.DiningTables', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.DiningTables (
        TableId     INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_DiningTables PRIMARY KEY,
        Code        NVARCHAR(10)   NOT NULL CONSTRAINT UQ_DiningTables_Code UNIQUE,
        Zone        NVARCHAR(50)   NOT NULL,   -- Outside / Non-smoking section / Bar area / VIP section
        Seats       INT            NOT NULL,
        Shape       NVARCHAR(10)   NULL,       -- 'round', 'long' or NULL
        SortOrder   INT            NOT NULL CONSTRAINT DF_DiningTables_SortOrder DEFAULT (0),
        IsActive    BIT            NOT NULL CONSTRAINT DF_DiningTables_IsActive DEFAULT (1)
    );
END
GO

/* ---------- Table bookings ---------- */
IF OBJECT_ID(N'dbo.Bookings', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Bookings (
        BookingId    INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Bookings PRIMARY KEY,
        BookingDate  DATE           NOT NULL,
        ArrivalTime  TIME(0)        NOT NULL,
        Guests       INT            NOT NULL,
        TableId      INT            NULL,       -- NULL = "no preference"
        CustomerName NVARCHAR(100)  NOT NULL,
        Phone        NVARCHAR(30)   NOT NULL,
        Note         NVARCHAR(500)  NULL,
        Status       NVARCHAR(20)   NOT NULL CONSTRAINT DF_Bookings_Status DEFAULT (N'Pending'),
        CreatedAt    DATETIME2      NOT NULL CONSTRAINT DF_Bookings_CreatedAt DEFAULT (SYSUTCDATETIME()),
        CONSTRAINT FK_Bookings_DiningTables FOREIGN KEY (TableId) REFERENCES dbo.DiningTables (TableId),
        CONSTRAINT CK_Bookings_Status CHECK (Status IN (N'Pending', N'Confirmed', N'Seated', N'Cancelled', N'NoShow')),
        CONSTRAINT CK_Bookings_Guests CHECK (Guests BETWEEN 1 AND 40)
    );
    CREATE INDEX IX_Bookings_BookingDate ON dbo.Bookings (BookingDate);

    /* Guests stay as long as they like, so a table is held for the whole day.
       This stops two active bookings for the same table on the same day,
       even if two people press "Book" at the same moment. */
    CREATE UNIQUE INDEX UX_Bookings_Table_Day
        ON dbo.Bookings (TableId, BookingDate)
        WHERE TableId IS NOT NULL AND Status <> N'Cancelled' AND Status <> N'NoShow';
END
GO

/* ---------- Collection orders ---------- */
IF OBJECT_ID(N'dbo.Orders', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Orders (
        OrderId        INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Orders PRIMARY KEY,
        OrderDate      DATE           NOT NULL,
        CollectionTime TIME(0)        NOT NULL,
        CustomerName   NVARCHAR(100)  NOT NULL,
        Phone          NVARCHAR(30)   NOT NULL,
        Note           NVARCHAR(500)  NULL,
        Total          DECIMAL(10,2)  NOT NULL,
        Status         NVARCHAR(20)   NOT NULL CONSTRAINT DF_Orders_Status DEFAULT (N'New'),
        CreatedAt      DATETIME2      NOT NULL CONSTRAINT DF_Orders_CreatedAt DEFAULT (SYSUTCDATETIME()),
        CONSTRAINT CK_Orders_Status CHECK (Status IN (N'New', N'Preparing', N'Ready', N'Collected', N'Cancelled'))
    );
    CREATE INDEX IX_Orders_OrderDate ON dbo.Orders (OrderDate);
END
GO

/* The name and price are copied onto each line, so old orders stay
   correct even if the menu changes or a dish is deleted later. */
IF OBJECT_ID(N'dbo.OrderItems', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.OrderItems (
        OrderItemId INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_OrderItems PRIMARY KEY,
        OrderId     INT            NOT NULL,
        ItemId      INT            NULL,
        ItemName    NVARCHAR(250)  NOT NULL,
        UnitPrice   DECIMAL(10,2)  NOT NULL,
        Quantity    INT            NOT NULL,
        CONSTRAINT FK_OrderItems_Orders FOREIGN KEY (OrderId) REFERENCES dbo.Orders (OrderId) ON DELETE CASCADE,
        CONSTRAINT CK_OrderItems_Quantity CHECK (Quantity BETWEEN 1 AND 50)
    );
    CREATE INDEX IX_OrderItems_OrderId ON dbo.OrderItems (OrderId);
END
GO

/* ---------- Staff logins for the dashboard ----------
   Passwords are never stored: only a salted hash made by the API.   */
IF OBJECT_ID(N'dbo.StaffUsers', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.StaffUsers (
        StaffId      INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_StaffUsers PRIMARY KEY,
        Username     NVARCHAR(50)   NOT NULL CONSTRAINT UQ_StaffUsers_Username UNIQUE,
        DisplayName  NVARCHAR(100)  NOT NULL,
        PasswordHash NVARCHAR(500)  NOT NULL,
        IsActive     BIT            NOT NULL CONSTRAINT DF_StaffUsers_IsActive DEFAULT (1),
        CreatedAt    DATETIME2      NOT NULL CONSTRAINT DF_StaffUsers_CreatedAt DEFAULT (SYSUTCDATETIME())
    );
END
GO

/* ---------- Add the restaurant's tables (same codes as the website's floor plan) ---------- */
DECLARE @t TABLE (Code NVARCHAR(10), Zone NVARCHAR(50), Seats INT, Shape NVARCHAR(10), SortOrder INT);
INSERT INTO @t (Code, Zone, Seats, Shape, SortOrder) VALUES
 (N'O1', N'Outside', 4, NULL, 1), (N'O2', N'Outside', 4, NULL, 2), (N'O3', N'Outside', 4, NULL, 3),
 (N'O4', N'Outside', 6, NULL, 4), (N'O5', N'Outside', 6, NULL, 5), (N'O6', N'Outside', 6, NULL, 6),
 (N'O7', N'Outside', 8, NULL, 7), (N'O8', N'Outside', 8, NULL, 8), (N'O9', N'Outside', 10, NULL, 9),
 (N'N1', N'Non-smoking section', 4, NULL, 10), (N'N2', N'Non-smoking section', 4, NULL, 11),
 (N'N3', N'Non-smoking section', 4, NULL, 12), (N'N4', N'Non-smoking section', 4, NULL, 13),
 (N'N5', N'Non-smoking section', 4, NULL, 14),
 (N'B1', N'Bar area', 4, N'round', 15), (N'B2', N'Bar area', 4, N'round', 16),
 (N'B3', N'Bar area', 4, N'round', 17), (N'B4', N'Bar area', 4, N'round', 18),
 (N'V1', N'VIP section', 10, N'long', 19), (N'V2', N'VIP section', 4, N'round', 20), (N'V3', N'VIP section', 4, N'round', 21);

INSERT INTO dbo.DiningTables (Code, Zone, Seats, Shape, SortOrder)
SELECT t.Code, t.Zone, t.Seats, t.Shape, t.SortOrder
FROM @t t
WHERE NOT EXISTS (SELECT 1 FROM dbo.DiningTables d WHERE d.Code = t.Code);
GO

PRINT 'Silver Fox booking, order, specials and staff tables are ready.';
