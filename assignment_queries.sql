-- Assignment SQL Queries

-- Question 1: Total payment amount per date (latest 5)
SELECT
  DATE(paymentDate) AS payment_date,
  SUM(amount)       AS total_amount
FROM payments
GROUP BY DATE(paymentDate)
ORDER BY payment_date DESC
LIMIT 5;

-- Question 2: Average credit limit per customer (grouped by name and country)
SELECT
  customerName AS customer_name,
  country,
  AVG(creditLimit) AS avg_credit_limit
FROM customers
GROUP BY customer_name, country;

-- Question 3: Total price of products ordered (by product and quantity)
SELECT
  productCode                 AS product_code,
  quantityOrdered             AS quantity_ordered,
  SUM(quantityOrdered * priceEach) AS total_price
FROM orderdetails
GROUP BY product_code, quantity_ordered;

-- Question 4: Highest amount per check number
SELECT
  checkNumber AS check_number,
  MAX(amount) AS highest_amount
FROM payments
GROUP BY check_number;
