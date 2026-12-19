use EmployeeDB
select * from [dbo].[EmpData]



SELECT
    @@SERVERNAME                          AS ServerName,      -- use this as "Server" in Power BI
    SERVERPROPERTY('MachineName')         AS HostName,
    SERVERPROPERTY('InstanceName')        AS InstanceName,    -- NULL = default instance
    DB_NAME()                             AS CurrentDatabase; -- use as "Database"