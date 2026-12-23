/* ============================================================================
   PRIME SOLUTIONS | SQL DATA ANALYSIS
   Database: PostgreSQL | Platform: Supabase

   Purpose: Queries used to explore sales, profitability, customers, products,
   markets, discounts and shipping patterns.

   Notes:
   - The table name contains a space and is enclosed in double quotes.
   - Sales is used as a proxy for revenue where required.
   ============================================================================ */


/* 00. NULL PROFIT CHECK
   Identify records where profit is missing.
*/
select * from "Prime Solutions" where profit is null;


/* ============================================================================
   01. TOP 10 PROFITABLE PRODUCTS
   ============================================================================ */

/* Initial approach — individual records, retained for reference:

select product_id, product_name, category, sub_category, profit from "Prime Solutions"
order by profit
where profit notnull
desc
limit 10

*/

/*
   This approach would return the ten most profitable individual records.
   A product could therefore appear more than once.

   The objective is to identify the ten products generating the highest
   aggregated profit. The data must first be grouped by product, after which
   profit can be summed for each product.

   Both product_id and product_name are used for grouping because product
   names alone are not a reliable unique identifier.
*/

select product_id, product_name, sum(profit) as aggregated_profit from "Prime Solutions"
where profit notnull
Group by product_name, product_id

order by aggregated_profit
desc
limit 10;

/* Grouping by both product_id and product_name distinguishes products that
   may otherwise be difficult to identify by name alone. */


/* ============================================================================
   02. TOP 10 CUSTOMERS BY SALES
   ============================================================================ */

/*
   Customer records are grouped before sales are aggregated. This produces
   total sales per customer name.

   Limitation:
   The dataset does not provide a unique customer ID. Customers with identical
   names may therefore be grouped together, potentially affecting accuracy.
*/

Select customer_name, sum(sales) as Total_Sales from "Prime Solutions"
group by customer_name
order by total_sales
desc
limit 10;


/* ============================================================================
   03. REGION-WISE SALES
   ============================================================================ */

/* Calculate total sales for each region. */

select region, sum(sales) as Total_sales from "Prime Solutions"
group by region
order by region asc;


/* ============================================================================
   04. CATEGORY-WISE AVERAGE PROFIT
   ============================================================================ */

/* Calculate the average profit recorded for each product category. */

select category, avg(profit) average_profit from "Prime Solutions"
group by category;


/* ============================================================================
   05. DISCOUNT ANALYSIS
   ============================================================================ */

/* Calculate the highest individual discount recorded in each category. */

select category, max(discount) as Highest_Discount_A from "Prime Solutions"
group by category;

/*
   The query above returns the single highest discount recorded per category.

   However, "highest discount category" is ambiguous because it does not
   specify how the discount should be measured. Another interpretation is
   to compare how frequently discounts are applied across categories.
*/

/* Count records with a discount greater than zero in each category. */

select category, count(discount) as Highest_discount_B from "Prime Solutions"
where discount > 0
group by category;

/*
   This counts discounted records per category. It helps identify categories
   with the greatest number of discounted records; it does not calculate the
   average discount or the highest discount value.
*/


/* ============================================================================
   06. ORDERS WITH NEGATIVE PROFIT
   ============================================================================ */

/* Identify transaction records where profit is negative. */

select * from "Prime Solutions"
where profit notnull and profit < 0
order by profit
asc;

/*
   Results are ordered in ascending order, placing the most negative profit
   values first.

   This query identifies loss-making transaction records, not necessarily
   loss-making products overall.
*/


/* ============================================================================
   07. MONTHLY SALES TREND — ALL YEARS COMBINED
   ============================================================================ */

/* Alternative query retained for reference:

select to_char(order_date, 'Month') as Month , sum (sales) as total_sales
from "Prime Solutions"
group by month;

   This calculates sales for each calendar month across all years.
*/


/* ============================================================================
   08. MONTHLY SALES TREND — YEARLY BREAKDOWN
   ============================================================================ */

/* Earlier attempt retained for reference:

select to_char(order_date, 'Month') as Month, sum(sales) as total_sales
from "Prime Solutions"
group by month

   The final query separates results by year and month, allowing monthly sales
   patterns to be compared across different years.
*/

/* One of the more challenging queries in this project. */

select extract(year from order_date) as Year, to_char(order_date, 'Month') as Month, sum(sales) as total_sales
from "Prime Solutions"
group by extract(year from order_date), to_char(order_date, 'Month'), extract(month from order_date)
order by year, extract(month from order_date);


/* ============================================================================
   09. MARKET-WISE REVENUE
   ============================================================================ */

/*
   The dataset does not contain a separate revenue column. For this analysis,
   the sales column is used as a proxy for revenue.
*/

select market, sum (sales) as total_sales from "Prime Solutions"
group by market;


/* ============================================================================
   10. TOP-PERFORMING SUB-CATEGORIES
   ============================================================================ */

/*
   "Top-performing" can refer to more than one performance measure.
   This analysis therefore compares sub-categories using both total profit
   and total sales.
*/

/* Total profit by sub-category. */

select sub_category, sum (profit) as total_profit from "Prime Solutions"
group by sub_category;


/* Total sales by sub-category. */

select sub_category, sum(sales) as Total_sales from "Prime Solutions"
group by sub_category;

/* The two queries can produce different rankings because sales and profit
   measure different aspects of performance. */


/* ============================================================================
   11. SHIPPING MODE USAGE ANALYSIS
   ============================================================================ */

/*
   Count distinct orders associated with each shipping mode.
   COUNT(DISTINCT order_id) avoids counting multiple order lines as separate
   orders.
*/

select ship_mode, count(distinct order_id) as shipping_count from "Prime Solutions"
group by ship_mode;
