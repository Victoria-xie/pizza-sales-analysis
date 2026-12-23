-- Pizza Sales Analysis | MySQL
-- 数据库：pizza_project
-- 数据表：pizza_sales（已导入 CSV 的销售明细表）
-- 本脚本仅查询数据，不创建、删除或修改原始表。

-- 1. 选择数据库并查看数据
USE pizza_project;

SELECT * FROM pizza_sales LIMIT 20;

-- 2. 设置统计时间范围
-- 起始日期包含，结束日期不包含。默认统计 2015 全年。
-- 第三季度示例：将下方改为 '2015-07-01' 和 '2015-10-01'。
SET @start_date = '2015-01-01';
SET @end_date = '2016-01-01';

-- 3. 五项核心 KPI
-- 同一订单可能包含多行明细，订单数使用 COUNT(DISTINCT order_id)。
SELECT
    ROUND(COALESCE(SUM(total_price), 0), 2) AS total_revenue,
    ROUND(SUM(total_price) / NULLIF(COUNT(DISTINCT order_id), 0), 2) AS avg_order_value,
    COALESCE(SUM(quantity), 0) AS total_pizzas_sold,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(quantity) / NULLIF(COUNT(DISTINCT order_id), 0), 2) AS avg_pizzas_per_order
FROM pizza_sales
WHERE order_date >= @start_date AND order_date < @end_date;

-- 4. 按星期统计订单量，周一到周日
-- DAYNAME 的显示语言取决于 MySQL 的 lc_time_names 设置。
SELECT
    DAYNAME(order_date) AS order_day,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
WHERE order_date >= @start_date AND order_date < @end_date
GROUP BY WEEKDAY(order_date), DAYNAME(order_date)
ORDER BY WEEKDAY(order_date);

-- 5. 按实际日期统计订单趋势
SELECT
    order_date,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(total_price), 2) AS total_revenue
FROM pizza_sales
WHERE order_date >= @start_date AND order_date < @end_date
GROUP BY order_date
ORDER BY order_date;

-- 6. 按小时统计订单量
SELECT
    HOUR(order_time) AS order_hour,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
WHERE order_date >= @start_date AND order_date < @end_date
GROUP BY HOUR(order_time)
ORDER BY order_hour;

-- 7. 计算同一时间范围内的总营收和总销量，供占比查询使用
SELECT SUM(total_price), SUM(quantity)
INTO @total_revenue, @total_quantity
FROM pizza_sales
WHERE order_date >= @start_date AND order_date < @end_date;

-- 8. 各品类营收、销量及占比
-- 占比为数值百分数，例如 25.00 表示 25%。
SELECT
    pizza_category,
    CAST(SUM(total_price) AS DECIMAL(14,2)) AS total_revenue,
    ROUND(100.0 * SUM(total_price) / NULLIF(@total_revenue, 0), 2) AS revenue_pct,
    SUM(quantity) AS total_quantity_sold,
    ROUND(100.0 * SUM(quantity) / NULLIF(@total_quantity, 0), 2) AS quantity_pct
FROM pizza_sales
WHERE order_date >= @start_date AND order_date < @end_date
GROUP BY pizza_category
ORDER BY total_revenue DESC, pizza_category;

-- 9. 各尺寸营收、销量及占比
SELECT
    pizza_size,
    CAST(SUM(total_price) AS DECIMAL(14,2)) AS total_revenue,
    ROUND(100.0 * SUM(total_price) / NULLIF(@total_revenue, 0), 2) AS revenue_pct,
    SUM(quantity) AS total_quantity_sold,
    ROUND(100.0 * SUM(quantity) / NULLIF(@total_quantity, 0), 2) AS quantity_pct
FROM pizza_sales
WHERE order_date >= @start_date AND order_date < @end_date
GROUP BY pizza_size
ORDER BY total_revenue DESC, pizza_size;

-- 10. 各品类销量排名
SELECT pizza_category, SUM(quantity) AS total_quantity_sold
FROM pizza_sales
WHERE order_date >= @start_date AND order_date < @end_date
GROUP BY pizza_category
ORDER BY total_quantity_sold DESC, pizza_category;

-- 11. 畅销前 5 款，按菜单名称合并不同尺寸
SELECT pizza_name, SUM(quantity) AS total_pizza_sold
FROM pizza_sales
WHERE order_date >= @start_date AND order_date < @end_date
GROUP BY pizza_name
ORDER BY total_pizza_sold DESC, pizza_name
LIMIT 5;

-- 12. 销量最低的 5 款
SELECT pizza_name, SUM(quantity) AS total_pizza_sold
FROM pizza_sales
WHERE order_date >= @start_date AND order_date < @end_date
GROUP BY pizza_name
ORDER BY total_pizza_sold ASC, pizza_name
LIMIT 5;

-- 13. 单独查询 2015 年第三季度畅销前 5 款
-- 日期范围同时限定年份和季度。
SELECT pizza_name, SUM(quantity) AS total_pizza_sold
FROM pizza_sales
WHERE order_date >= '2015-07-01' AND order_date < '2015-10-01'
GROUP BY pizza_name
ORDER BY total_pizza_sold DESC, pizza_name
LIMIT 5;


