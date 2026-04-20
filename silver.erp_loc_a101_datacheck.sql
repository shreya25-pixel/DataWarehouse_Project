SELECT TOP (1000) [cid]
      ,[cntry]
  FROM [Datastructure].[bronze].[erp_loc_a101]

---1.Checking the primary key is same for other table
---2.Checking the data standerdization 

---1.Checking the primary key is same for other table
select cst_key
from silver.crm_cust_info
Result = the cust_key has '-'

---2.Checking the data standerdization 
select distinct cntry
from bronze.erp_loc_a101
---Result = The data has abbrevations, null and blank space 




