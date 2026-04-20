SELECT TOP (1000) [sls_ord_num]
      ,[sls_prd_key]
      ,[sls_cust_id]
      ,[sls_order_dt]
      ,[sls_ship_dt]
      ,[sls_due_dt]
      ,[sls_sales]
      ,[sls_quantity]
      ,[sls_price]
  FROM [Datastructure].[bronze].[crm_sales_info]

  ---1.checking for unwanted spaces in string 
  ---2. Check the date format
  ---3.Deling with date format
  ---4.checking for sales, quantity and price columns for negative, null and zero


---1.checking for unwanted spaces in string 
select sls_ord_num
from bronze.crm_sales_info
where sls_ord_num != trim(sls_ord_num)
---Result = No extra space found

---Check the date format
select sls_order_dt
from bronze.crm_sales_info
where sls_order_dt <=0
-- result - we have date as 0, fix those

---checking for invalid date 
select*
from bronze.crm_sales_info
where sls_order_dt > sls_ship_dt or sls_order_dt > sls_due_dt
--Result = Data is clean


--Fixing
select
nullif(sls_order_dt, 0) sls_order_dt
from bronze.crm_sales_info
where sls_order_dt <=0 or len(sls_order_dt) != 8 or sls_order_dt >20501230

---4.checking for sales, quantity and price columns for negative, null and zero
select 
sls_sales as old_sls_sales,
sls_quantity,
sls_price as old_sls_price,

case when sls_sales is null or sls_sales <=0 or sls_sales != sls_quantity * abs(sls_price)
     then sls_quantity*abs(sls_price)
	else sls_sales 
end as sls_sales,

case when sls_price is null or sls_price <=0
     then sls_sales/nullif(sls_quantity,0)
	 else sls_price
end as sls_price
from bronze.crm_sales_info
where sls_sales != sls_quantity*sls_price
or sls_sales is null or sls_quantity is null or sls_price is null
or sls_sales <=0 or sls_quantity <=0 or sls_price <=0






