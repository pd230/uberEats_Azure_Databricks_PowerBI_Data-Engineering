CREATE OR ALTER PROCEDURE dbo.Api_waterMarkUpdate_storeProcedure 
    @endpoint_name VARCHAR(100),
    @new_watermark DATETIMEOFFSET
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.api_watermark_control
    SET last_watermark = @new_watermark
    where endpoint_name = @endpoint_name
        AND last_watermark < @new_watermark

END
