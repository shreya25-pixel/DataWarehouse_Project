---select cst_id, count(*) from(
select 
ci.cst_id,
ci.cst_key,
ci.cst_firstname as Firstname,
ci.cst_lastname as Lastname,
ci.cst_material_satus,
case when ci.cst_gndr != 'n/a' then ci.cst_gndr --- CRM is the master for gendre info
     else coalesce(ca.gen, 'n/a')
end as new_gen,
ci.cst_create_date as Create_date,
ca.bdate as Birthday,
la.cntry as Country
from silver.crm_cust_info ci
left join silver.erp_cust_a212 ca
on   ci.cst_key = ca.cid
left join silver.erp_loc_a101 la
on   ci.cst_key = la.cid
----) t group by cst_id
---having count(*)>1