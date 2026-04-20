insert into silver.erp_loc_a101(
cid,
cntry
)
select 
---Removin '-' from primary key
replace(cid, '-', '') cid,
---Data standerdization for cntry column
case when trim(cntry) = 'DE' then 'Germany'
     when trim(cntry) in ('US', 'USA') then 'United States'
	 when trim (cntry) ='' or cntry is null then 'N/A'
	 else trim(cntry)
end cntry
from bronze.erp_loc_a101