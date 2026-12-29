CREATE OR ALTER TRIGGER trg_raw_orders_last_modified
ON dbo.raw_orders
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF TRIGGER_NESTLEVEL() > 1
        RETURN;

    UPDATE o
    SET last_modified =
        CONVERT(VARCHAR(30), SYSUTCDATETIME(), 126)
    FROM dbo.raw_orders o
    INNER JOIN inserted i
        ON o.order_id = i.order_id;
END;
GO


CREATE OR ALTER TRIGGER trg_raw_order_items_last_modified
ON dbo.raw_order_items
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF TRIGGER_NESTLEVEL() > 1
        RETURN;

    UPDATE oi
    SET last_modified =
        CONVERT(VARCHAR(30), SYSUTCDATETIME(), 126)
    FROM dbo.raw_order_items oi
    INNER JOIN inserted i
        ON oi.order_item_id = i.order_item_id;
END;
GO

CREATE OR ALTER TRIGGER trg_raw_restaurants_last_modified
ON dbo.raw_restaurants
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF TRIGGER_NESTLEVEL() > 1
        RETURN;

    UPDATE r
    SET last_modified =
        CONVERT(VARCHAR(30), SYSUTCDATETIME(), 126)
    FROM dbo.raw_restaurants r
    INNER JOIN inserted i
        ON r.restaurant_id = i.restaurant_id;
END;
GO

CREATE OR ALTER TRIGGER trg_raw_customers_last_modified
ON dbo.raw_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF TRIGGER_NESTLEVEL() > 1
        RETURN;

    UPDATE c
    SET last_modified =
        CONVERT(VARCHAR(30), SYSUTCDATETIME(), 126)
    FROM dbo.raw_customers c
    INNER JOIN inserted i
        ON c.customer_id = i.customer_id;
END;
GO