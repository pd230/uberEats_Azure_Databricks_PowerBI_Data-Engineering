CREATE USER [ubereatadf1] FROM EXTERNAL PROVIDER

GO

ALTER ROLE [db_datareader]
ADD MEMBER [ubereatadf1];

Go

GRANT EXECUTE
ON OBJECT::dbo.UpdatePipelineWatermark
TO [ubereatadf1];