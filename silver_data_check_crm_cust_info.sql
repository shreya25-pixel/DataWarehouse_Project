SELECT TOP (1000) [cst_id]
      ,[cst_key]
      ,[cst_firstname]
      ,[cst_lastname]
      ,[cst_material_satus]
      ,[cst_gndr]
      ,[cst_create_date]
  FROM [Datastructure].[bronze].[crm_cust_info]

  --Checking the quality issues for bronze.crm_cust_info
  --1.checking the primary key is unique and not null
  --2.check for unwanted spaces
  --3.checking for consistency of data and handeling the null values

  ---1.checking the primary key
  select cst_id, count(*)
  from bronze.crm_cust_info
  group by cst_id
  having count(*) > 1 or cst_id is null
  ----Result - need to fix duplicates and null values

  --2.checking for unwanted space in string datatype 
  select cst_firstname, cst_lastname
  from bronze.crm_cust_info
  where cst_firstname != trim(cst_firstname) or cst_lastname != trim(cst_lastname)
  ----Result - need to fix the extra space in cst_firstname & cst_lastname columns

  --3.Data Standardization & Consistency
   select distinct cst_material_satus
   from bronze.crm_cust_info
   ----Result - having values abbrevations S, M and Null

   ---3.checking data standerdization for column cst_gndr
   select distinct cst_gndr
   from bronze.crm_cust_info
   --Result - having abbrevations M, F, and Null





