SELECT TOP (1000) [ID]
      ,[cat]
      ,[subcat]
      ,[maintenance]
  FROM [Datastructure].[bronze].[erp_px_cat_g1v2]

  ---1.Ceck the primary key
  ---2.Check extra space in string
  ---3.Check the data standerdization 

  ---2.Check extra space in string
  select cat
  from bronze.erp_px_cat_g1v2
  where cat != trim (cat)
  ---Result = Data is clean

  ---2.Check extra space in string
  select subcat
  from bronze.erp_px_cat_g1v2
  where subcat != trim(subcat)
  ---Result = Data is clean 

 ---3.Check the data standerdization
  select distinct maintenance
  from bronze.erp_px_cat_g1v2

  select maintenance
  from bronze.erp_px_cat_g1v2
  where maintenance != trim(maintenance)