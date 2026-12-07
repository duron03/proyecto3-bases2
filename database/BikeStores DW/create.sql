CREATE DATABASE [BikeStores DW] COLLATE Modern_Spanish_CI_AS;
GO

USE [BikeStores DW];
GO

CREATE SCHEMA [production];
GO

CREATE SCHEMA [sales];
GO

CREATE TABLE [dbo].[DimDate] (
    [DateKey] int NOT NULL,
    [Date] datetime NULL,
    [FullDateUK] char(10) NULL,
    [FullDateUSA] char(10) NULL,
    [DayOfMonth] varchar(2) NULL,
    [DaySuffix] varchar(4) NULL,
    [DayName] varchar(9) NULL,
    [DayOfWeekUSA] char(1) NULL,
    [DayOfWeekUK] char(1) NULL,
    [DayOfWeekInMonth] varchar(2) NULL,
    [DayOfWeekInYear] varchar(2) NULL,
    [DayOfQuarter] varchar(3) NULL,
    [DayOfYear] varchar(3) NULL,
    [WeekOfMonth] varchar(1) NULL,
    [WeekOfQuarter] varchar(2) NULL,
    [WeekOfYear] varchar(2) NULL,
    [Month] tinyint NULL,
    [MonthName] varchar(9) NULL,
    [MonthOfQuarter] varchar(2) NULL,
    [Quarter] char(1) NULL,
    [QuarterName] varchar(9) NULL,
    [Year] smallint NULL,
    [YearName] char(7) NULL,
    [MonthYear] char(10) NULL,
    [MMYYYY] char(6) NULL,
    [FirstDayOfMonth] date NULL,
    [LastDayOfMonth] date NULL,
    [FirstDayOfQuarter] date NULL,
    [LastDayOfQuarter] date NULL,
    [FirstDayOfYear] date NULL,
    [LastDayOfYear] date NULL,
    [IsHolidayUSA] bit NULL,
    [IsWeekday] bit NULL,
    [HolidayUSA] varchar(50) NULL,
    [IsHolidayUK] bit NULL,
    [HolidayUK] varchar(50) NULL,
    CONSTRAINT [PK_DimDate] PRIMARY KEY CLUSTERED ([DateKey])
);
GO

CREATE TABLE [production].[DimProducts] (
    [product_key] int IDENTITY(1, 1) NOT NULL,
    [product_id] int NOT NULL,
    [product_name] varchar(255) NOT NULL,
    [list_price] decimal(10, 2) NOT NULL,
    [brand_id] int NOT NULL,
    [brand_name] varchar(255) NOT NULL,
    [category_id] int NOT NULL,
    [category_name] varchar(255) NOT NULL,
    CONSTRAINT [PK_DimProducts] PRIMARY KEY CLUSTERED ([product_key])
);
GO

CREATE TABLE [production].[DimStocks] (
    [stocks_key] int IDENTITY(1, 1) NOT NULL,
    [store_id] int NOT NULL,
    [store_name] varchar(255) NOT NULL,
    [product_id] int NOT NULL,
    [product_name] varchar(255) NOT NULL,
    [product_brand_id] int NOT NULL,
    [product_brand_name] varchar(255) NOT NULL,
    [product_category_id] int NOT NULL,
    [product_category_name] varchar(255) NOT NULL,
    [quantity] int NULL,
    CONSTRAINT [PK_DimStocks] PRIMARY KEY CLUSTERED ([stocks_key])
);
GO

CREATE TABLE [sales].[DimCustomers_hist] (
    [customer_key] int IDENTITY(1, 1) NOT NULL,
    [customer_id] int NOT NULL,
    [full_name] varchar(511) NOT NULL,
    [phone] varchar(25) NULL,
    [email] varchar(255) NOT NULL,
    [street] varchar(255) NULL,
    [city] varchar(50) NULL,
    [state] varchar(25) NULL,
    [zip_code] varchar(5) NULL,
    [start_date] datetime NULL,
    [end_date] datetime NULL,
    CONSTRAINT [PK_DimCustomers] PRIMARY KEY CLUSTERED ([customer_key])
);
GO

CREATE TABLE [sales].[DimOrder_items] (
    [order_item_key] int IDENTITY(1, 1) NOT NULL,
    [order_id] int NOT NULL,
    [item_id] int NOT NULL,
    [product_id] int NOT NULL,
    [product_name] varchar(255) NULL,
    [product_brand_id] int NOT NULL,
    [product_brand_name] varchar(255) NULL,
    [product_category_id] int NOT NULL,
    [product_category_name] varchar(255) NULL,
    [quantity] int NULL,
    [list_price] decimal(10, 2) NULL,
    [discount] decimal(4, 2) NULL,
    CONSTRAINT [PK_DimOrder_items] PRIMARY KEY CLUSTERED ([order_item_key])
);
GO

CREATE TABLE [sales].[DimOrders] (
    [order_key] int IDENTITY(1, 1) NOT NULL,
    [order_id] int NOT NULL,
    [customer_id] int NOT NULL,
    [customer_full_name] varchar(511) NOT NULL,
    [customer_phone] varchar(25) NULL,
    [customer_email] varchar(255) NOT NULL,
    [customer_street] varchar(255) NULL,
    [customer_city] varchar(50) NULL,
    [customer_state] varchar(25) NULL,
    [customer_zip_code] varchar(5) NULL,
    [order_status] tinyint NOT NULL,
    [order_date] date NOT NULL,
    [required_date] date NOT NULL,
    [shipped_date] date NULL,
    [store_id] int NOT NULL,
    [store_name] varchar(255) NOT NULL,
    [store_phone] varchar(25) NULL,
    [store_email] varchar(255) NULL,
    [store_street] varchar(255) NULL,
    [store_city] varchar(255) NULL,
    [store_state] varchar(10) NULL,
    [store_zip_code] varchar(5) NULL,
    [staff_id] int NOT NULL,
    [staff_full_name] varchar(101) NOT NULL,
    [staff_email] varchar(255) NOT NULL,
    [staff_phone] varchar(25) NULL,
    [staff_active] tinyint NOT NULL,
    [staff_store_id] int NOT NULL,
    [staff_manager_id] int NULL,
    CONSTRAINT [PK_DimOrders] PRIMARY KEY CLUSTERED ([order_key])
);
GO

CREATE TABLE [sales].[DimStaffs] (
    [staff_key] int IDENTITY(1, 1) NOT NULL,
    [staff_id] int NOT NULL,
    [full_name] varchar(101) NOT NULL,
    [email] varchar(255) NOT NULL,
    [phone] varchar(25) NULL,
    [active] tinyint NOT NULL,
    [store_id] int NOT NULL,
    [manager_id] int NULL,
    CONSTRAINT [PK_DimStaffs] PRIMARY KEY CLUSTERED ([staff_key])
);
GO

CREATE TABLE [sales].[DimStores_hist] (
    [store_key] int IDENTITY(1, 1) NOT NULL,
    [store_id] int NULL,
    [store_name] varchar(255) NOT NULL,
    [phone] varchar(25) NULL,
    [email] varchar(255) NULL,
    [street] varchar(255) NULL,
    [city] varchar(255) NULL,
    [state] varchar(10) NULL,
    [zip_code] varchar(5) NULL,
    [start_date] datetime NULL,
    [end_date] datetime NULL,
    CONSTRAINT [PK_DimStores] PRIMARY KEY CLUSTERED ([store_key])
);
GO

CREATE TABLE [dbo].[FactTable] (
    [order_key] int NOT NULL,
    [order_item_key] int NOT NULL,
    [product_key] int NOT NULL,
    [customer_key] int NOT NULL,
    [store_key] int NOT NULL,
    [staff_key] int NOT NULL,
    [stock_key] int NOT NULL,
    [order_quantity] int NOT NULL,
    [current_stock_quantity] int NOT NULL,
    [list_price] decimal(10, 2) NOT NULL,
    [discount] decimal(4, 2) NOT NULL,
    [order_status] tinyint NOT NULL,
    [order_date_key] int NOT NULL,
    [required_date_key] int NOT NULL,
    [shipped_date_key] int NOT NULL,
    CONSTRAINT [CK_FactTable_CurrentStockQuantity] CHECK ([current_stock_quantity] >= 0),
    CONSTRAINT [CK_FactTable_Discount] CHECK ([discount] BETWEEN 0 AND 1),
    CONSTRAINT [CK_FactTable_ListPrice] CHECK ([list_price] >= 0),
    CONSTRAINT [CK_FactTable_OrderQuantity] CHECK ([order_quantity] > 0),
    CONSTRAINT [CK_FactTable_OrderStatus] CHECK ([order_status] IN (1, 2, 3, 4))
);
GO

ALTER TABLE [dbo].[FactTable] ADD CONSTRAINT [FK_FactTable_DimCustomers] FOREIGN KEY ([customer_key]) REFERENCES [sales].[DimCustomers_hist] ([customer_key]);
GO

ALTER TABLE [dbo].[FactTable] ADD CONSTRAINT [FK_FactTable_DimOrder_items] FOREIGN KEY ([order_item_key]) REFERENCES [sales].[DimOrder_items] ([order_item_key]);
GO

ALTER TABLE [dbo].[FactTable] ADD CONSTRAINT [FK_FactTable_DimOrders] FOREIGN KEY ([order_key]) REFERENCES [sales].[DimOrders] ([order_key]);
GO

ALTER TABLE [dbo].[FactTable] ADD CONSTRAINT [FK_FactTable_DimProducts] FOREIGN KEY ([product_key]) REFERENCES [production].[DimProducts] ([product_key]);
GO

ALTER TABLE [dbo].[FactTable] ADD CONSTRAINT [FK_FactTable_DimStaffs] FOREIGN KEY ([staff_key]) REFERENCES [sales].[DimStaffs] ([staff_key]);
GO

ALTER TABLE [dbo].[FactTable] ADD CONSTRAINT [FK_FactTable_DimStocks] FOREIGN KEY ([stock_key]) REFERENCES [production].[DimStocks] ([stocks_key]);
GO

ALTER TABLE [dbo].[FactTable] ADD CONSTRAINT [FK_FactTable_DimStores] FOREIGN KEY ([store_key]) REFERENCES [sales].[DimStores_hist] ([store_key]);
GO

ALTER TABLE [dbo].[FactTable] ADD CONSTRAINT [FK_FactTable_OrderDate] FOREIGN KEY ([order_date_key]) REFERENCES [dbo].[DimDate] ([DateKey]);
GO

ALTER TABLE [dbo].[FactTable] ADD CONSTRAINT [FK_FactTable_RequiredDate] FOREIGN KEY ([required_date_key]) REFERENCES [dbo].[DimDate] ([DateKey]);
GO

ALTER TABLE [dbo].[FactTable] ADD CONSTRAINT [FK_FactTable_ShippedDate] FOREIGN KEY ([shipped_date_key]) REFERENCES [dbo].[DimDate] ([DateKey]);
GO
