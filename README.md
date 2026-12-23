# 🍕 Pizza Sales Analysis | 披萨销售数据分析

[English](#english) · [简体中文](#简体中文)

## 📊 Dashboard Preview | 仪表盘预览

![Pizza Sales Dashboard](111.png)

## 🎬 Dashboard Demo | 仪表盘演示


https://github.com/user-attachments/assets/777594bc-0eef-4400-b8f3-923961d0c1f2



## English

### Project Overview

An end-to-end pizza sales analysis project using MySQL and Excel to explore 2015 sales data, identify order trends, analyze product performance, and build an interactive dashboard.

### Tools

- **MySQL** — KPI calculations, aggregation, filtering and ranking
- **Excel** — PivotTables, charts, timelines and interactive dashboards

### Key Metrics

| Metric | Result |
|---|---:|
| Total Revenue | $817,860.05 |
| Total Orders | 21,350 |
| Pizzas Sold | 49,574 |
| Average Order Value | $38.31 |
| Pizzas per Order | 2.32 |

### Key Findings

- Friday was the busiest weekday with 3,538 orders.
- Noon was the busiest hour with 2,520 orders.
- Classic was the best-selling category with 14,888 pizzas.
- Large pizzas generated 45.89% of total revenue.
- Classic Deluxe was the best-selling pizza (2,453).
- Brie Carre was the least-selling pizza (490).

### Interactive Dashboard

The Excel dashboard includes five KPIs, weekday and hourly trends, revenue breakdowns, and product rankings. Changing the timeline filter automatically updates connected PivotTables and dashboard charts.

### How to Reproduce

1. Import `pizza_sales.csv` into `pizza_project.pizza_sales` in MySQL.
2. Run `pizza_sales_analysis.sql` in MySQL Workbench.
3. Open `pizza项目的数据处理.xlsx` in Microsoft Excel.
4. Select different date ranges using the dashboard timeline.

---

## 简体中文

### 项目简介

使用 MySQL 和 Excel 对披萨店 2015 年销售数据进行完整分析，研究订单趋势、产品表现和营收分布，并制作交互式销售仪表盘。

### 使用工具

- **MySQL** — 核心指标计算、聚合查询、筛选及排名
- **Excel** — 数据透视表、图表、时间线及交互式仪表盘

### 核心指标

| 指标 | 结果 |
|---|---:|
| 总营收 | $817,860.05 |
| 总订单数 | 21,350 |
| 披萨销量 | 49,574 |
| 平均订单金额 | $38.31 |
| 每单平均披萨数量 | 2.32 |

### 主要发现

- 周五订单量最高，共 3,538 单。
- 中午 12 点最繁忙，共 2,520 单。
- Classic 品类销量最高，共 14,888 个披萨。
- 大号披萨贡献了 45.89% 的总营收。
- Classic Deluxe 销量最高，共 2,453 个。
- Brie Carre 销量最低，共 490 个。

### 仪表盘交互

仪表盘展示五项核心指标、订单趋势、营收占比和产品排名。选择不同的时间范围时，关联的数据透视表和图表会同步更新。

### 复现步骤

1. 将 `pizza_sales.csv` 导入 MySQL 的 `pizza_project.pizza_sales` 表。
2. 使用 MySQL Workbench 运行 `pizza_sales_analysis.sql`。
3. 使用 Microsoft Excel 打开 `pizza项目的数据处理.xlsx`。
4. 通过时间线切换日期，查看看板联动效果。

---

## 📁 Project Files | 项目文件

| File | Description | 说明 |
|---|---|---|
| `pizza_sales.csv` | Source Data | 原始数据 |
| `pizza_sales_analysis.sql` | SQL Analysis | SQL 分析脚本 |
| `pizza项目的数据处理.xlsx` | Excel Dashboard | Excel 看板 |
| `111.png` | Dashboard Preview | 看板预览 |
| `Pizza Background.jpg` | Background Asset | 背景素材 |
| `Pizza_Sales_Dashboard_Demo.mov.mov` | Video Demo | 演示视频 |
| `详细操作过程.pdf` | Project Walkthrough | 操作复盘 |

**Note:** Orders are counted by distinct `order_id`. Pizza volume is the sum of `quantity`.

**注：** 订单数按 `order_id` 去重计算，披萨销量为 `quantity` 之和。
