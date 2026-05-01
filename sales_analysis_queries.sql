UPDATE super_store_sales
SET ship_date = TO_DATE(ship_date, 'yyyy/mm/dd')


--cleaning up the table
ALTER TABLE super_store_sales
    RENAME COLUMN "product_ID" TO product_id


    --finding the best perfoming customers
 SELECT customer_id,
 max(sales)
 from super_store_sales
group by 1
order by 2 DESC


--final table 
SELECT *
from super_store_sales