# Pizza Sales Analysis | 披萨销售数据分析

[English](#english) · [简体中文](#简体中文)

![Pizza Sales Dashboard](111.png)

[▶ Watch the dashboard demo | 观看仪表盘演示](Pizza_Sales_Dashboard_Demo.mov.mov)

## English

### Overview

Analyze a pizza store’s 2015 sales using MySQL and Excel. The project examines order trends, revenue by category and size, and best- and worst-selling pizzas.

### Dashboard

The Excel dashboard includes five KPIs, weekday and hourly trends, sales breakdowns and product rankings. Selecting a date range on the timeline updates the connected PivotTables and dashboard visuals.

### Full-year results

| Metric | Result |
|---|---:|
| Revenue | $817,860.05 |
| Orders | 21,350 |
| Pizzas sold | 49,574 |
| Average order value | $38.31 |
| Pizzas per order | 2.32 |

Friday was the busiest weekday (3,538 orders), and noon was the busiest hour (2,520 orders). Classic led categories by volume (14,888 pizzas). Large pizzas accounted for 45.89% of revenue. The Classic Deluxe sold the most (2,453), and the Brie Carre sold the least (490).

### Reproduce

1. Import `pizza_sales.csv` into `pizza_project.pizza_sales` in MySQL. Use DATE for `order_date`, TIME for `order_time` and DECIMAL for prices.
2. Run `pizza_sales_analysis.sql` in MySQL Workbench. Edit `@start_date` and `@end_date` to change the period. The end date is exclusive.
3. Open the Excel workbook and use the timeline to explore different periods. WPS may display some Excel features differently.

## 简体中文

### 项目介绍

使用 MySQL 和 Excel 分析披萨店 2015 年销售数据，研究订单趋势、品类与尺寸营收分布，以及畅销和滞销产品。

### 仪表盘

看板展示五项核心指标、星期和小时订单趋势、销售占比及产品排名。调整时间线的日期范围后，已连接的数据透视表和看板图表会联动更新。

### 全年结果

总营收 **$817,860.05**，订单 **21,350** 单，售出 **49,574** 个披萨。平均订单金额 **$38.31**，每单平均 **2.32** 个披萨。

周五订单最多（3,538 单），中午 12 点最忙（2,520 单）。Classic 品类销量最高（14,888 个），大号披萨贡献 45.89% 的营收。Classic Deluxe 销量最高（2,453 个），Brie Carre 最低（490 个）。

### 复现步骤

1. 将 CSV 导入 MySQL 的 `pizza_project.pizza_sales` 表。日期、时间和价格字段分别使用 DATE、TIME 和 DECIMAL 类型。
2. 在 MySQL Workbench 中运行 SQL 文件。修改 `@start_date` 和 `@end_date` 可筛选时间，结束日期不包含在统计范围内。
3. 使用 Microsoft Excel 桌面版打开工作簿，通过时间线切换日期。WPS 可能无法完整显示部分 Excel 功能。

## Project files | 项目文件

| File | Description | 说明 |
|---|---|---|
| `pizza_sales.csv` | Source data | 原始销售数据 |
| `pizza_sales_analysis.sql` | MySQL analysis | SQL 分析脚本 |
| `pizza项目的数据处理.xlsx` | PivotTables and dashboard | 数据透视表与看板 |
| `111.png` | Dashboard preview | 看板预览 |
| `Pizza Background.jpg` | Background asset | 背景素材 |
| `详细操作过程.pdf` | Project walkthrough | 操作复盘 |
| `Pizza_Sales_Dashboard_Demo.mov.mov` | Timeline demo | 时间筛选联动演示 |

Orders use distinct `order_id`; pizza volume sums `quantity`.  
订单数按 `order_id` 去重，披萨销量为 `quantity` 之和。
