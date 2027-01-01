Create table dbo.api_watermark_control(
     endpoint_name VARCHAR(255) PRIMARY KEY,
     last_watermark DATETIMEOFFSET NOT NULL
);

INSERT INTO dbo.api_watermark_control
(endpoint_name, last_watermark)
VALUES
('payments', '2026-12-30T00:00:00Z'),
('deliveries', '2026-12-30T00:00:00Z'),
('ratings', '2026-12-30T00:00:00Z'),
('order_status', '2026-12-30T00:00:00Z');

SELECT * FROM dbo.api_watermark_control;