select *
from SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.CUSTOMER

select *
from SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.ORDERS

select c.c_custkey,
    c.c_name,
    c.c_nationkey,
    sum(o.o_totalprice) total_order_price
from SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.CUSTOMER c
left join SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.ORDERS o
    on c.c_custkey = o.o_custkey
group by 
    c.c_custkey,
    c.c_name,
    c.c_nationkey


select O_ORDERDATE,
    o_totalprice
from SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.ORDERS 

USE ROLE ACCOUNTADMIN;
ALTER ACCOUNT SET CORTEX_ENABLED_CROSS_REGION = 'ANY_REGION';

-- Running total of orders accumulated by order date
SELECT 
    O_ORDERDATE,
    COUNT(*) AS daily_order_count,
    SUM(O_TOTALPRICE) AS daily_order_total,
    SUM(COUNT(*)) OVER (ORDER BY O_ORDERDATE) AS accumulated_order_count,
    SUM(SUM(O_TOTALPRICE)) OVER (ORDER BY O_ORDERDATE) AS accumulated_order_total
FROM SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.ORDERS
GROUP BY O_ORDERDATE
ORDER BY O_ORDERDATE;

with customer_orders as (
SELECT 
    O_ORDERDATE,
    COUNT(*) AS daily_order_count,
    SUM(O_TOTALPRICE) AS daily_order_total,
    SUM(COUNT(*)) OVER (ORDER BY O_ORDERDATE) AS accumulated_order_count,
    SUM(SUM(O_TOTALPRICE)) OVER (ORDER BY O_ORDERDATE) AS accumulated_order_total
FROM SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.ORDERS
GROUP BY O_ORDERDATE
ORDER BY O_ORDERDATE;
) 
SELECT * FROM customer_orders;

select * from ANALYTICS.DBT.CUMULATIVE_ORDERS_BY_DATE

drop table ANALYTICS.DBT.SNOWFLAKE_CUSTOMER_ORDER_TOTAL
drop table ANALYTICS.DBT.MY_FIRST_DBT_MODEL;
drop table ANALYTICS.DBT.MY_SECOND_DBT_MODEL;

drop view analytics.DBT.MY_SECOND_DBT_MODEL

grant usage on database analytics to role analyst;
grant usage on warehouse SF_RAJIB_XS_01 to role analyst;

select * from dbt.my_first_dbt_model

select * from ANALYTICS.DBT.MY_SECOND_DBT_MODEL

select * from ANALYTICS.DBT.AUDIT

select * from ANALYTICS.DBT.FIRST_MODEL

select * from ANALYTICS.DBT.FIRST_MODEL_SNAPSHOT

select * from ANALYTICS.DBT.SNOWFLAKE_CUSTOMER_ORDER_TOTAL

select * from ANALYTICS.DBT.MACRO_TEST_MODEL