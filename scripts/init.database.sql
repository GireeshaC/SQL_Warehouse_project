/*
=====================================================================
Create database and schemas
====================================================================
script purpose
  this script creates a new database names 'Datawarehouse' after checking if it already exists.
  if the database exists, it is dropped and recreated. Additionally, the script sets up threee schemas
  within the database: 'Bronze', 'silver'. 'gold'.
WARNING
  running this scripts wil drop the enitre 'Datawarehouse' database if it exists.
  All data in the database will be permanently deleted. proceed with caution
  and ensure you have proper backups before running this scripts/
*/

--switch to master
use master;

--drop and recreate datawarehouse database
if exists (select 1 from sys.database where name = 'Datawarehouse')
begin
  alter database datawarehouse set single_useer with rollback immediate
  drop database datawarehouse
end
go
--create the datawarehouse database
Create database datawarehouse;

--switch to datawarehouse
use datawarehouse

--create schemas
create schema bronze;
go
create schema silver;
go
create schema gold;
go
