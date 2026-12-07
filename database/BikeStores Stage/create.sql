CREATE DATABASE [BikeStores Stage] COLLATE Modern_Spanish_CI_AS;
GO

USE [BikeStores Stage];
GO

CREATE SCHEMA production;
GO

CREATE SCHEMA sales;
GO

CREATE TABLE production.brands (
    brand_id int NOT NULL,
    brand_name varchar(255) NOT NULL
);
GO

CREATE TABLE production.categories (
    category_id int NOT NULL,
    category_name varchar(255) NOT NULL
);
GO

CREATE TABLE production.products (
    product_id int NOT NULL,
    product_name varchar(255) NOT NULL,
    brand_id int NOT NULL,
    category_id int NOT NULL,
    list_price decimal(10, 2) NOT NULL
);
GO

CREATE TABLE production.stocks (
    store_id int NOT NULL,
    product_id int NOT NULL,
    quantity int NULL
);
GO

CREATE TABLE sales.customers (
    customer_id int NOT NULL,
    full_name varchar(511) NOT NULL,
    phone varchar(25) NULL,
    email varchar(255) NOT NULL,
    street varchar(255) NULL,
    city varchar(50) NULL,
    state varchar(25) NULL,
    zip_code varchar(5) NULL
);
GO

CREATE TABLE sales.order_items (
    order_id int NOT NULL,
    item_id int NOT NULL,
    product_id int NOT NULL,
    quantity int NOT NULL,
    list_price decimal(10, 2) NOT NULL,
    discount decimal(4, 2) NOT NULL
);
GO

CREATE TABLE sales.orders (
    order_id int NOT NULL,
    customer_id int NULL,
    order_status tinyint NOT NULL,
    order_date date NOT NULL,
    required_date date NOT NULL,
    shipped_date date NULL,
    store_id int NOT NULL,
    staff_id int NOT NULL
);
GO

CREATE TABLE sales.staffs (
    staff_id int NOT NULL,
    full_name varchar(101) NOT NULL,
    email varchar(255) NOT NULL,
    phone varchar(25) NULL,
    active tinyint NOT NULL,
    store_id int NOT NULL,
    manager_id int NULL
);
GO

CREATE TABLE sales.stores (
    store_id int NOT NULL,
    store_name varchar(255) NOT NULL,
    phone varchar(25) NULL,
    email varchar(255) NULL,
    street varchar(255) NULL,
    city varchar(255) NULL,
    state varchar(10) NULL,
    zip_code varchar(5) NULL
);
GO
