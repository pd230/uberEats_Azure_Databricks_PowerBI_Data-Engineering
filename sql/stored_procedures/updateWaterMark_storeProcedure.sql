CREATE OR ALTER PROCEDURE dbo.UpdatePipelineWatermark
    @TableName VARCHAR(100),
    @NewWatermark DATETIME2
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.pipeline_control
    SET
        last_watermark_value = @NewWatermark,
        last_run_end = SYSUTCDATETIME(),
        last_run_status = 'SUCCESS',
        updated_at = SYSUTCDATETIME()
    WHERE table_name = @TableName
      AND is_active = 1
      AND (
          last_watermark_value IS NULL
          OR @NewWatermark > last_watermark_value
      );
END;
GO

GRANT EXECUTE
ON OBJECT::dbo.UpdatePipelineWatermark
TO [ubereatadf1];