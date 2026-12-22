/*
=========================================================================
stored procedure: Load bronze layer (source -> bronze)
=========================================================================
script purpose:
  this stored procedure loads data into the 'bronze' schema from external csv files.
  it performs the following actions
  - Truncates the bronze tables before loading data.
  - uses the BULK INSERT cammand to load data from csv files to bronze tables.
paramaters:
  none.
this stored procedure does not accept any parameters or return any values.

usage example:
  EXEC bronze.load_broze
=========================================================================
--creating the store procedure for all data entering the store
exec bronze.load_broze
create or alter procedure bronze.load_broze as 
begin

	declare @start_time datetime, @end_time datetime, @batch_start_time datetime, @batch_end_time datetime;
	begin try
	print '==========================';
	print 'Loading bronze layer';
	print '==========================';

	print '--------------------------';
	print 'Loading CRM TABLES';
	print '--------------------------';
	--insert massive amt of data using bulk insert
	set @start_time = GETDATE();
	print'>>Truncating Table: bronze.crm_cust_info';
	truncate table bronze.crm_cust_info
	print'>>inserting data into: bronze.crm_cust_info';
	bulk insert bronze.crm_cust_info
	from 'C:\Users\ALW\Downloads\data wearhouse project\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
	with (
		firstrow = 2, --insert the data skipping 1st row--
		fieldterminator = ',', --should be proper wt type of charecter mention their we should mention here also
		tablock
	);
	set @end_time = GETDATE();
	print '>> Load Duration: ' +cast(datediff(second,@start_time,@end_time) as nvarchar) + 'seconds';

	--if we run twice in the same data so we use 'truncate' for quick delete and re setting the data for empty table
	--truncate table bronze.crm_cust_info
	--once inserted should be check data quality check
	--the data in each column and check that the data has not shifted and is in the correct columns
	--select count(*) from bronze.crm_cust_info

	set @start_time = GETDATE();
	print'>>Truncating Table: bronze.crm_prd_info';
	truncate table bronze.crm_prd_info
	print'>>inserting data into: bronze.crm_prd_info';
	bulk insert bronze.crm_prd_info
	from 'C:\Users\ALW\Downloads\data wearhouse project\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
	with (
		firstrow = 2, --insert the data skipping 1st row--
		fieldterminator = ',', --should be proper wt type of charecter mention their we should mention here also
		tablock
	);
	set @end_time = GETDATE();
	print '>> Load Duration: ' +cast(datediff(second,@start_time,@end_time) as nvarchar) + 'seconds';

	set @start_time = GETDATE();
	print'>>Truncating Table: bronze.crm_sales_details';
	truncate table bronze.crm_sales_details;
	print'>>inserting data into: bronze.crm_sales_details';
	bulk insert bronze.crm_sales_details
	from 'C:\Users\ALW\Downloads\data wearhouse project\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
	with (
		firstrow = 2, --insert the data skipping 1st row--
		fieldterminator = ',', --should be proper wt type of charecter mention their we should mention here also
		tablock
	);
	set @end_time = GETDATE();
	print '>> Load Duration: ' +cast(datediff(second,@start_time,@end_time) as nvarchar) + 'seconds';

	print '--------------------------';
	print 'Loading ERP TABLES';
	print '--------------------------';
	set @start_time = GETDATE();
	print'>>Truncating Table: bronze.erp_cust_az12';
	truncate table bronze.erp_cust_az12;
	print'>>inserting data into: bronze.erp_cust_az12';
	bulk insert bronze.erp_cust_az12
	from 'C:\Users\ALW\Downloads\data wearhouse project\sql-data-warehouse-project\datasets\source_erp\CUST_AZ12.csv'
	with (
		firstrow = 2, --insert the data skipping 1st row--
		fieldterminator = ',', --should be proper wt type of charecter mention their we should mention here also
		tablock
	);
	set @end_time = GETDATE();
	print '>> Load Duration: ' +cast(datediff(second,@start_time,@end_time) as nvarchar) + 'seconds';

	set @start_time = GETDATE();
	print'>>Truncating Table: bronze.erp_loc_a101';
	truncate table bronze.erp_loc_a101;
	print'>>inserting data into: bronze.erp_loc_a101';
	bulk insert bronze.erp_loc_a101
	from 'C:\Users\ALW\Downloads\data wearhouse project\sql-data-warehouse-project\datasets\source_erp\LOC_A101.csv'
	with (
		firstrow = 2, --insert the data skipping 1st row--
		fieldterminator = ',', --should be proper wt type of charecter mention their we should mention here also
		tablock
	);
	set @end_time = GETDATE();
	print '>> Load Duration: ' +cast(datediff(second,@start_time,@end_time) as nvarchar) + 'seconds';

	set @start_time = GETDATE();
	print'>>Truncating Table: bronze.erp_px_cat_g1v2';
	truncate table bronze.erp_px_cat_g1v2;
	print'>>inserting data into: bronze.erp_px_cat_g1v2';
	bulk insert bronze.erp_px_cat_g1v2
	from 'C:\Users\ALW\Downloads\data wearhouse project\sql-data-warehouse-project\datasets\source_erp\PX_CAT_G1V2.csv'
	with (
		firstrow = 2, --insert the data skipping 1st row--
		fieldterminator = ',', --should be proper wt type of charecter mention their we should mention here also
		tablock
	);
	set @end_time = GETDATE();
	print '>> Load Duration: ' +cast(datediff(second,@start_time,@end_time) as nvarchar) + 'seconds';
	print'>>------------';

	set @batch_end_time = GETDATE();
	print '=========================================';
	print 'Loading Bronze Layer is completed';
	print '    -Total Load Duration; ' +cast(datediff(second,@batch_start_time, @batch_end_time) as nvarchar) +  'seconds';
	print '=========================================';
	end try
	begin catch
		print '=========================================';
		print 'ERROR OCCURED DURING LOADING BRONZE LAYER'
		print 'error message' +error_message();
		print 'error message' + cast (error_number() as nvarchar);
		print 'error message' + cast (error_state() as nvarchar);
		print '=========================================';
	end catch
end
