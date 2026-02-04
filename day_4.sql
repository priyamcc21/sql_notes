select distinct sub_category
,case when sub_category in('Art', 'Paper') then 'Stationary' else sub_category end as sc_group
from my_orders
order by sc_group , sub_category;