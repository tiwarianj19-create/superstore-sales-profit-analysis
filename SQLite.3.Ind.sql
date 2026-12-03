SELECT name
FROM sqlite_master
WHERE type = 'table';

ALTER TABLE "SampleSuperstoreexcelsheet1" RENAME TO order_lines;
SELECT COUNT(*) AS total_product_lines
FROM order_lines;
PRAGMA table_info(order_lines);

-- Q3. What do the first 10 Superstore records look like?
SELECT *
FROM order_lines
LIMIT 10;

-- Q4. What are the sales, discount and profit for 10 product lines?
SELECT Sales, Discount, Profit
FROM order_lines
LIMIT 10;

-- Q5. Which product categories does Superstore sell?
SELECT DISTINCT Category
FROM order_lines;

-- Q6. Which category and region combinations appear in the data?
SELECT DISTINCT Category, Region
FROM order_lines;

-- Q7. How can we give the output columns readable headings?
SELECT
    Category AS "Product Category",
    Sales AS "Sales Amount",
    Profit AS "Line Profit"
FROM order_lines
LIMIT 10;

-- Q8. Which product lines are in the Furniture category?
SELECT Category, Region, Sales
FROM order_lines
WHERE Category = 'Furniture'
LIMIT 15;




-- Q10. Which product lines had sales of at least 500?
SELECT Category, Region, Sales
FROM order_lines
WHERE Sales >= 500
ORDER BY Sales DESC
LIMIT 15;

-- Q11. Which Furniture lines made the biggest losses?
SELECT Category, Region, Sales, Discount, Profit
FROM order_lines
WHERE Category = 'Furniture' AND Profit < 0
ORDER BY Profit ASC
LIMIT 15;

-- Q12. Which product lines were sold in the East or West region?
SELECT Category, Region, Sales
FROM order_lines
WHERE Region = 'East' OR Region = 'West'
LIMIT 15;

-- Q13. Which loss-making lines are outside Technology?
SELECT Category, Region, Profit
FROM order_lines
WHERE NOT (Category = 'Technology') AND Profit < 0
ORDER BY Profit ASC
LIMIT 15;

-- Q14. Which product lines received discounts from 20% to 50%?
SELECT Category, Region, Discount, Profit
FROM order_lines
WHERE Discount BETWEEN 0.20 AND 0.50
LIMIT 15;

-- Q15. Which lines belong to Furniture or Technology?
SELECT Category, Region, Sales, Profit
FROM order_lines
WHERE Category IN ('Furniture', 'Technology')
LIMIT 15;

-- Q16. Which regions remain after excluding East and West?
SELECT DISTINCT Region
FROM order_lines
WHERE Region NOT IN ('East', 'West');

-- Q17. Which Furniture or Technology lines made the biggest losses
-- among lines carrying a discount of 20% to 50%?
SELECT Category, Region, Sales, Discount, Profit
FROM order_lines
WHERE Category IN ('Furniture', 'Technology')
  AND Discount BETWEEN 0.20 AND 0.50
  AND Profit < 0
ORDER BY Profit ASC
LIMIT 20;