CREATE TABLE orders(
    [row_id] FLOAT NULL,
    [order_id] NVARCHAR(255) NULL,
    [order_date] DATETIME NULL,
    [ship_date] DATETIME NULL,
    [ship_mode] NVARCHAR(255) NULL,
    [customer_id] NVARCHAR(255) NULL,
    [customer_name] NVARCHAR(255) NULL,
    [segment] NVARCHAR(255) NULL,
    [country] NVARCHAR(255) NULL,
    [city] NVARCHAR(255) NULL,
    [state] NVARCHAR(255) NULL,
    [postal_code] FLOAT NULL,
    [region] NVARCHAR(255) NULL,
    [product_id] NVARCHAR(255) NULL,
    [category] NVARCHAR(255) NULL,
    [sub_category] NVARCHAR(255) NULL,
    [product_name] NVARCHAR(255) NULL,
    [sales] FLOAT NULL,
    [quantity] FLOAT NULL,
    [discount] FLOAT NULL,
    [profit] FLOAT NULL,
    [order_status] VARCHAR(20) NULL
);

drop table orders;