insert into silver.crm_cust_info (
cst_id,
cst_key,
cst_firstname,
cst_lastname,
cst_material_satus,
cst_gndr,
cst_create_date)
select
cst_id,
cst_key,
trim(cst_firstname) as cst_firstname,
trim(cst_lastname) as cst_lastname,

---fixing the data consitency for cst_material_satus column
case when trim(upper(cst_material_satus)) = 'S' then 'Single'
     when trim(upper(cst_material_satus)) = 'M' then 'Married'
	 else 'n/a'
end cst_material_satus,

----fixing the  data consistency for cst_gndr column
case when trim(upper(cst_gndr)) = 'F' then 'Female'
     when trim(upper(cst_gndr)) = 'M' then 'Male'
	 else 'N/A'
end cst_gndr,

cst_create_date
from(
----fixing the primary key duplicates and null
select *,
ROW_NUMBER() over (partition by cst_id order by cst_create_date desc) as flag_last
from bronze.crm_cust_info
where cst_id is not null
)t where flag_last = 1


