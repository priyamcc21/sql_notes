select sub_category , sum(sales)
from my_orders
group by sub_category;

select sub_category ,category,  sum(sales)
from my_orders
group by sub_category, category;

select sub_category ,category, region, sum(sales)
from my_orders
group by sub_category, category, region;




