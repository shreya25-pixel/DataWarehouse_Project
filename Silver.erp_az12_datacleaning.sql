insert into silver.erp_cust_az12(
cid,
bdate,
gen)

select
---removing the NAS from primary key
case when cid like 'NAS%' then substring(cid, 4, len(cid))
     else cid
end cid,
---removing the future bdate 
case when bdate > getdate() then null
     else bdate
end as bdate,
---Data standerdization for gen column 
case when upper(trim(gen)) in ('F', 'Female') then 'Female'
     when upper(trim(gen)) in ('M', 'Male') then 'Male'
	 else 'N/A'
end as gen
from bronze.erp_cust_az12