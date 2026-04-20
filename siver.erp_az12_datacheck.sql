SELECT TOP (1000) [cid]
      ,[bdate]
      ,[gen]
  FROM [Datastructure].[bronze].[erp_cust_az12]

---1.Check for the primary key is unique and not null
---2.Check for the extra space in string colunmn
---3.check the date format
---4.Check for data consistensy and standerdization 

---Note- we have to connect silver_crm_cust_info and this table, so check for the primary key are same 

select* from silver.crm_cust_info

---3.check the date format
select distinct bdate
from bronze.erp_cust_az12
where bdate < '1924-01-01' or bdate>getdate()
---Result = bdate are in future, replace those values as null

---4.Check for data consistensy and standerdization 
select distinct gen 
from bronze.erp_cust_az12
----Result = Column has null, blank space and abbrevations 
