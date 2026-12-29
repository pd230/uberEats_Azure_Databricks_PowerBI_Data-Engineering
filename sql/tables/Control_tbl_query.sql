INSERT INTO dbo.pipeline_control
(
    control_id,
    source_name,
    schema_name,
    table_name,
    load_type,
    watermark_column,
    last_watermark_value,
    batch_size,
    target_table,
    is_active,
    last_run_start,
    last_run_end,
    last_run_status,
    created_at,
    updated_at
)
VALUES
(
    1, 'SQL', 'dbo', 'raw_customers',
    'INCREMENTAL', 'last_modified',
    '2024-12-31 00:00:00',
    10000, 'bronze_customers', 1,
    NULL, NULL, NULL,
    SYSDATETIME(), SYSDATETIME()
),
(
    2, 'SQL', 'dbo', 'raw_restaurants',
    'INCREMENTAL', 'last_modified',
    '2024-12-31 00:00:00',
    10000, 'bronze_restaurants', 1,
    NULL, NULL, NULL,
    SYSDATETIME(), SYSDATETIME()
),
(
    3, 'SQL', 'dbo', 'raw_orders',
    'INCREMENTAL', 'last_modified',
    '2024-12-31 00:00:00',
    10000, 'bronze_orders', 1,
    NULL, NULL, NULL,
    SYSDATETIME(), SYSDATETIME()
),
(
    4, 'SQL', 'dbo', 'raw_order_items',
    'FULL', NULL,
    NULL,
    10000, 'bronze_order_items', 1,
    NULL, NULL, NULL,
    SYSDATETIME(), SYSDATETIME()
);

INSERT INTO dbo.pipeline_control
(
    control_id,
    source_name,
    schema_name,
    table_name,
    load_type,
    watermark_column,
    last_watermark_value,
    batch_size,
    target_table,
    is_active,
    last_run_start,
    last_run_end,
    last_run_status,
    created_at,
    updated_at
)
VALUES
(
    1, 'SQL', 'dbo', 'raw_customers',
    'INCREMENTAL', 'last_modified',
    '2024-12-31 00:00:00',
    10000, 'bronze_customers', 1,
    NULL, NULL, NULL,
    SYSDATETIME(), SYSDATETIME()
),
(
    2, 'SQL', 'dbo', 'raw_restaurants',
    'INCREMENTAL', 'last_modified',
    '2024-12-31 00:00:00',
    10000, 'bronze_restaurants', 1,
    NULL, NULL, NULL,
    SYSDATETIME(), SYSDATETIME()
),
(
    3, 'SQL', 'dbo', 'raw_orders',
    'INCREMENTAL', 'last_modified',
    '2024-12-31 00:00:00',
    10000, 'bronze_orders', 1,
    NULL, NULL, NULL,
    SYSDATETIME(), SYSDATETIME()
),
(
    4, 'SQL', 'dbo', 'raw_order_items',
    'FULL', NULL,
    NULL,
    10000, 'bronze_order_items', 1,
    NULL, NULL, NULL,
    SYSDATETIME(), SYSDATETIME()
);