-- Retail Data Quality System
-- 50 analytical and data-quality queries for MySQL 8.0+

USE retail_data_quality_system;

-- Query 1: Returns the total number of imported transaction rows.
SELECT COUNT(*) AS transaction_rows
FROM transactions;

-- Query 2: Returns the first ten transactions in chronological order.
SELECT *
FROM transactions
ORDER BY transaction_date, transaction_time, row_id
LIMIT 10;

-- Query 3: Calculates total gross sales and net sales.
SELECT
    ROUND(SUM(gross_sales_ron), 2) AS gross_sales_ron,
    ROUND(SUM(net_sales_ron), 2) AS net_sales_ron
FROM transactions;

-- Query 4: Calculates total gross profit.
SELECT ROUND(SUM(net_sales_ron - cost_amount_ron), 2) AS gross_profit_ron
FROM transactions;

-- Query 5: Calculates the overall gross margin percentage.
SELECT ROUND(
    SUM(net_sales_ron - cost_amount_ron) / NULLIF(SUM(net_sales_ron), 0) * 100,
    2
) AS gross_margin_pct
FROM transactions;

-- Query 6: Calculates the average transaction value.
SELECT ROUND(AVG(net_sales_ron), 2) AS average_transaction_value_ron
FROM transactions;

-- Query 7: Calculates the total number of units sold.
SELECT SUM(quantity) AS total_units
FROM transactions;

-- Query 8: Calculates the overall return rate.
SELECT ROUND(AVG(returned_flag) * 100, 2) AS return_rate_pct
FROM transactions;

-- Query 9: Lists all active stores.
SELECT store_id, store_name, city, store_format
FROM stores
WHERE status = 'Active'
ORDER BY store_name;

-- Query 10: Lists all active products with their selling prices.
SELECT product_id, sku, product_name, unit_price_ron
FROM products
WHERE status = 'Active'
ORDER BY product_name;

-- Query 11: Counts customers by loyalty tier.
SELECT
    COALESCE(loyalty_tier, 'Missing') AS loyalty_tier,
    COUNT(*) AS customers
FROM customers
GROUP BY COALESCE(loyalty_tier, 'Missing')
ORDER BY customers DESC;

-- Query 12: Counts employees by department.
SELECT department, COUNT(*) AS employees
FROM employees
GROUP BY department
ORDER BY employees DESC, department;

-- Query 13: Calculates the average employee performance rating.
SELECT ROUND(AVG(performance_rating), 2) AS average_performance_rating
FROM employees;

-- Query 14: Lists suppliers with an on-time delivery rate below 90 percent.
SELECT supplier_id, supplier_name, on_time_delivery_pct, defect_rate_pct
FROM suppliers
WHERE on_time_delivery_pct < 0.90
ORDER BY on_time_delivery_pct;

-- Query 15: Counts products by status.
SELECT status, COUNT(*) AS products
FROM products
GROUP BY status
ORDER BY products DESC;

-- Query 16: Calculates the total inventory value.
SELECT ROUND(SUM(inventory_value_ron), 2) AS inventory_value_ron
FROM inventory;

-- Query 17: Counts inventory records flagged as stockouts.
SELECT COUNT(*) AS stockout_records
FROM inventory
WHERE stockout_flag = 1;

-- Query 18: Lists the currencies available in the exchange-rate table.
SELECT
    currency_code,
    MIN(rate_date) AS first_rate_date,
    MAX(rate_date) AS last_rate_date,
    COUNT(*) AS rate_days
FROM exchange_rates
GROUP BY currency_code
ORDER BY currency_code;

-- Query 19: Counts active validation rules by severity.
SELECT severity, COUNT(*) AS active_rules
FROM validation_rules
WHERE active_flag = 1
GROUP BY severity
ORDER BY FIELD(severity, 'Critical', 'High', 'Medium', 'Low');

-- Query 20: Counts error-code definitions by data-quality dimension.
SELECT dimension, COUNT(*) AS error_codes
FROM error_codes
GROUP BY dimension
ORDER BY error_codes DESC, dimension;

-- Query 21: Calculates net sales by year.
SELECT
    YEAR(transaction_date) AS sales_year,
    ROUND(SUM(net_sales_ron), 2) AS net_sales_ron
FROM transactions
GROUP BY YEAR(transaction_date)
ORDER BY sales_year;

-- Query 22: Calculates monthly net sales.
SELECT
    DATE_FORMAT(transaction_date, '%Y-%m') AS year_month,
    ROUND(SUM(net_sales_ron), 2) AS net_sales_ron
FROM transactions
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY year_month;

-- Query 23: Calculates net sales and gross profit by store.
SELECT
    s.store_id,
    s.store_name,
    ROUND(SUM(t.net_sales_ron), 2) AS net_sales_ron,
    ROUND(SUM(t.net_sales_ron - t.cost_amount_ron), 2) AS gross_profit_ron
FROM transactions t
JOIN stores s ON s.store_id = t.store_id
GROUP BY s.store_id, s.store_name
ORDER BY net_sales_ron DESC;

-- Query 24: Calculates net sales by region.
SELECT
    r.region_name,
    ROUND(SUM(t.net_sales_ron), 2) AS net_sales_ron
FROM transactions t
JOIN stores s ON s.store_id = t.store_id
JOIN regions r ON r.region_id = s.region_id
GROUP BY r.region_id, r.region_name
ORDER BY net_sales_ron DESC;

-- Query 25: Calculates net sales by product category.
SELECT
    c.category_name,
    ROUND(SUM(t.net_sales_ron), 2) AS net_sales_ron
FROM transactions t
JOIN products p ON p.product_id = t.product_id
JOIN categories c ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name
ORDER BY net_sales_ron DESC;

-- Query 26: Calculates sales performance by channel.
SELECT
    sc.channel_name,
    COUNT(*) AS transactions,
    ROUND(SUM(t.net_sales_ron), 2) AS net_sales_ron,
    ROUND(AVG(t.net_sales_ron), 2) AS average_transaction_value_ron
FROM transactions t
JOIN sales_channels sc ON sc.channel_id = t.channel_id
GROUP BY sc.channel_id, sc.channel_name
ORDER BY net_sales_ron DESC;

-- Query 27: Calculates sales performance by payment method, including missing values.
SELECT
    COALESCE(pm.payment_method, 'Missing or Invalid') AS payment_method,
    COUNT(*) AS transactions,
    ROUND(SUM(t.net_sales_ron), 2) AS net_sales_ron
FROM transactions t
LEFT JOIN payment_methods pm
    ON pm.payment_method_id = t.payment_method_id
GROUP BY COALESCE(pm.payment_method, 'Missing or Invalid')
ORDER BY net_sales_ron DESC;

-- Query 28: Returns the ten products with the highest net sales.
SELECT
    p.product_id,
    p.product_name,
    ROUND(SUM(t.net_sales_ron), 2) AS net_sales_ron
FROM transactions t
JOIN products p ON p.product_id = t.product_id
GROUP BY p.product_id, p.product_name
ORDER BY net_sales_ron DESC
LIMIT 10;

-- Query 29: Returns the ten products with the highest unit volume.
SELECT
    p.product_id,
    p.product_name,
    SUM(t.quantity) AS units_sold
FROM transactions t
JOIN products p ON p.product_id = t.product_id
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC
LIMIT 10;

-- Query 30: Calculates average discount by category.
SELECT
    c.category_name,
    ROUND(AVG(t.discount_pct) * 100, 2) AS average_discount_pct
FROM transactions t
JOIN products p ON p.product_id = t.product_id
JOIN categories c ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name
ORDER BY average_discount_pct DESC;

-- Query 31: Calculates gross margin by category and compares it with the target margin.
SELECT
    c.category_name,
    ROUND(
        SUM(t.net_sales_ron - t.cost_amount_ron) /
        NULLIF(SUM(t.net_sales_ron), 0) * 100,
        2
    ) AS actual_margin_pct,
    ROUND(c.target_margin_pct * 100, 2) AS target_margin_pct,
    ROUND(
        (
            SUM(t.net_sales_ron - t.cost_amount_ron) /
            NULLIF(SUM(t.net_sales_ron), 0) -
            c.target_margin_pct
        ) * 100,
        2
    ) AS variance_percentage_points
FROM transactions t
JOIN products p ON p.product_id = t.product_id
JOIN categories c ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name, c.target_margin_pct
ORDER BY actual_margin_pct DESC;

-- Query 32: Calculates return rate by category.
SELECT
    c.category_name,
    COUNT(*) AS transactions,
    SUM(t.returned_flag) AS returned_transactions,
    ROUND(AVG(t.returned_flag) * 100, 2) AS return_rate_pct
FROM transactions t
JOIN products p ON p.product_id = t.product_id
JOIN categories c ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name
ORDER BY return_rate_pct DESC;

-- Query 33: Calculates net sales by customer loyalty tier.
SELECT
    COALESCE(c.loyalty_tier, 'Missing') AS loyalty_tier,
    COUNT(*) AS transactions,
    ROUND(SUM(t.net_sales_ron), 2) AS net_sales_ron,
    ROUND(AVG(t.net_sales_ron), 2) AS average_transaction_value_ron
FROM transactions t
JOIN customers c ON c.customer_id = t.customer_id
WHERE t.customer_id <> 'GUEST'
GROUP BY COALESCE(c.loyalty_tier, 'Missing')
ORDER BY net_sales_ron DESC;

-- Query 34: Calculates guest versus registered-customer performance.
SELECT
    CASE WHEN customer_id = 'GUEST' THEN 'Guest' ELSE 'Registered' END AS customer_type,
    COUNT(*) AS transactions,
    ROUND(SUM(net_sales_ron), 2) AS net_sales_ron,
    ROUND(AVG(net_sales_ron), 2) AS average_transaction_value_ron
FROM transactions
GROUP BY CASE WHEN customer_id = 'GUEST' THEN 'Guest' ELSE 'Registered' END;

-- Query 35: Calculates sales by weekday.
SELECT
    c.day_name,
    COUNT(*) AS transactions,
    ROUND(SUM(t.net_sales_ron), 2) AS net_sales_ron
FROM transactions t
JOIN calendar c ON c.`date` = t.transaction_date
GROUP BY c.day_name
ORDER BY FIELD(c.day_name, 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday');

-- Query 36: Compares weekend and weekday performance.
SELECT
    CASE WHEN c.is_weekend = 1 THEN 'Weekend' ELSE 'Weekday' END AS day_type,
    COUNT(*) AS transactions,
    ROUND(SUM(t.net_sales_ron), 2) AS net_sales_ron,
    ROUND(AVG(t.net_sales_ron), 2) AS average_transaction_value_ron
FROM transactions t
JOIN calendar c ON c.`date` = t.transaction_date
GROUP BY c.is_weekend
ORDER BY c.is_weekend;

-- Query 37: Compares holiday and non-holiday performance.
SELECT
    CASE WHEN c.is_holiday = 1 THEN 'Holiday' ELSE 'Non-Holiday' END AS holiday_type,
    COUNT(*) AS transactions,
    ROUND(SUM(t.net_sales_ron), 2) AS net_sales_ron
FROM transactions t
JOIN calendar c ON c.`date` = t.transaction_date
GROUP BY c.is_holiday
ORDER BY c.is_holiday DESC;

-- Query 38: Calculates sales by hour of day.
SELECT
    HOUR(transaction_time) AS sales_hour,
    COUNT(*) AS transactions,
    ROUND(SUM(net_sales_ron), 2) AS net_sales_ron,
    ROUND(AVG(net_sales_ron), 2) AS average_transaction_value_ron
FROM transactions
GROUP BY HOUR(transaction_time)
ORDER BY sales_hour;

-- Query 39: Calculates supplier product count and average product margin potential.
SELECT
    s.supplier_id,
    s.supplier_name,
    COUNT(p.product_id) AS products,
    ROUND(AVG((p.unit_price_ron - p.unit_cost_ron) / NULLIF(p.unit_price_ron, 0)) * 100, 2)
        AS average_list_margin_pct
FROM suppliers s
LEFT JOIN products p ON p.supplier_id = s.supplier_id
GROUP BY s.supplier_id, s.supplier_name
ORDER BY products DESC, s.supplier_name;

-- Query 40: Calculates inventory stockout rate by store.
SELECT
    s.store_id,
    s.store_name,
    COUNT(*) AS inventory_records,
    SUM(i.stockout_flag) AS stockout_records,
    ROUND(AVG(i.stockout_flag) * 100, 2) AS stockout_rate_pct
FROM inventory i
JOIN stores s ON s.store_id = i.store_id
GROUP BY s.store_id, s.store_name
ORDER BY stockout_rate_pct DESC;

-- Query 41: Calculates inventory accuracy exceptions by store.
SELECT
    s.store_id,
    s.store_name,
    COUNT(*) AS variance_records,
    SUM(ABS(
        i.closing_stock -
        (i.opening_stock + i.received_units - i.sold_units + i.adjustment_units)
    )) AS absolute_unit_variance
FROM inventory i
JOIN stores s ON s.store_id = i.store_id
WHERE i.closing_stock <>
      i.opening_stock + i.received_units - i.sold_units + i.adjustment_units
GROUP BY s.store_id, s.store_name
ORDER BY variance_records DESC, absolute_unit_variance DESC;

-- Query 42: Calculates monthly store sales against monthly targets.
SELECT
    tg.year_month,
    tg.store_id,
    s.store_name,
    ROUND(COALESCE(SUM(t.net_sales_ron), 0), 2) AS actual_sales_ron,
    tg.sales_target_ron,
    ROUND(COALESCE(SUM(t.net_sales_ron), 0) - tg.sales_target_ron, 2) AS variance_ron,
    ROUND(COALESCE(SUM(t.net_sales_ron), 0) / NULLIF(tg.sales_target_ron, 0) * 100, 2)
        AS target_attainment_pct
FROM targets tg
JOIN stores s ON s.store_id = tg.store_id
LEFT JOIN transactions t
    ON t.store_id = tg.store_id
   AND DATE_FORMAT(t.transaction_date, '%Y-%m') = tg.year_month
GROUP BY tg.target_id, tg.year_month, tg.store_id, s.store_name, tg.sales_target_ron
ORDER BY tg.year_month, tg.store_id;

-- Query 43: Returns stores that missed their monthly sales target.
SELECT *
FROM (
    SELECT
        tg.year_month,
        tg.store_id,
        s.store_name,
        ROUND(COALESCE(SUM(t.net_sales_ron), 0), 2) AS actual_sales_ron,
        tg.sales_target_ron,
        ROUND(COALESCE(SUM(t.net_sales_ron), 0) - tg.sales_target_ron, 2) AS variance_ron
    FROM targets tg
    JOIN stores s ON s.store_id = tg.store_id
    LEFT JOIN transactions t
        ON t.store_id = tg.store_id
       AND DATE_FORMAT(t.transaction_date, '%Y-%m') = tg.year_month
    GROUP BY tg.target_id, tg.year_month, tg.store_id, s.store_name, tg.sales_target_ron
) x
WHERE x.variance_ron < 0
ORDER BY x.variance_ron;

-- Query 44: Calculates monthly transaction-count target attainment.
SELECT
    tg.year_month,
    tg.store_id,
    COUNT(t.row_id) AS actual_transactions,
    tg.transaction_target,
    COUNT(t.row_id) - tg.transaction_target AS variance_transactions,
    ROUND(COUNT(t.row_id) / NULLIF(tg.transaction_target, 0) * 100, 2) AS attainment_pct
FROM targets tg
LEFT JOIN transactions t
    ON t.store_id = tg.store_id
   AND DATE_FORMAT(t.transaction_date, '%Y-%m') = tg.year_month
GROUP BY tg.target_id, tg.year_month, tg.store_id, tg.transaction_target
ORDER BY tg.year_month, tg.store_id;

-- Query 45: Calculates monthly average basket value against target.
SELECT
    tg.year_month,
    tg.store_id,
    ROUND(AVG(t.net_sales_ron), 2) AS actual_basket_value_ron,
    tg.basket_value_target_ron,
    ROUND(AVG(t.net_sales_ron) - tg.basket_value_target_ron, 2) AS variance_ron
FROM targets tg
LEFT JOIN transactions t
    ON t.store_id = tg.store_id
   AND DATE_FORMAT(t.transaction_date, '%Y-%m') = tg.year_month
GROUP BY tg.target_id, tg.year_month, tg.store_id, tg.basket_value_target_ron
ORDER BY tg.year_month, tg.store_id;

-- Query 46: Calculates monthly return rate against target.
SELECT
    tg.year_month,
    tg.store_id,
    ROUND(AVG(t.returned_flag) * 100, 2) AS actual_return_rate_pct,
    ROUND(tg.return_rate_target_pct * 100, 2) AS target_return_rate_pct,
    ROUND((AVG(t.returned_flag) - tg.return_rate_target_pct) * 100, 2)
        AS variance_percentage_points
FROM targets tg
LEFT JOIN transactions t
    ON t.store_id = tg.store_id
   AND DATE_FORMAT(t.transaction_date, '%Y-%m') = tg.year_month
GROUP BY tg.target_id, tg.year_month, tg.store_id, tg.return_rate_target_pct
ORDER BY tg.year_month, tg.store_id;

-- Query 47: Detects duplicate transaction business keys.
SELECT
    transaction_id,
    COUNT(*) AS duplicate_rows
FROM transactions
GROUP BY transaction_id
HAVING COUNT(*) > 1
ORDER BY duplicate_rows DESC, transaction_id;

-- Query 48: Detects transactions with missing or invalid payment methods.
SELECT
    t.row_id,
    t.transaction_id,
    t.payment_method_id
FROM transactions t
LEFT JOIN payment_methods pm
    ON pm.payment_method_id = t.payment_method_id
WHERE t.payment_method_id IS NULL
   OR pm.payment_method_id IS NULL
ORDER BY t.row_id;

-- Query 49: Detects invalid product and channel references in transactions.
SELECT
    t.row_id,
    t.transaction_id,
    t.product_id,
    t.channel_id,
    CASE WHEN p.product_id IS NULL THEN 1 ELSE 0 END AS invalid_product_flag,
    CASE WHEN sc.channel_id IS NULL THEN 1 ELSE 0 END AS invalid_channel_flag
FROM transactions t
LEFT JOIN products p ON p.product_id = t.product_id
LEFT JOIN sales_channels sc ON sc.channel_id = t.channel_id
WHERE p.product_id IS NULL
   OR sc.channel_id IS NULL
ORDER BY t.row_id;

-- Query 50: Detects transaction arithmetic and range violations.
SELECT
    row_id,
    transaction_id,
    quantity,
    discount_pct,
    gross_sales_ron,
    net_sales_ron,
    ROUND(quantity * unit_price_ron, 2) AS expected_gross_sales_ron,
    ROUND(gross_sales_ron * (1 - discount_pct), 2) AS expected_net_sales_ron
FROM transactions
WHERE quantity NOT BETWEEN 1 AND 25
   OR discount_pct NOT BETWEEN 0 AND 0.60
   OR ABS(gross_sales_ron - quantity * unit_price_ron) > 0.02
   OR ABS(net_sales_ron - gross_sales_ron * (1 - discount_pct)) > 0.02
ORDER BY row_id;
