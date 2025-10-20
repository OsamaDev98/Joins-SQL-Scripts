USE MyDatabase;

-- Retrieve all data from customers and orders as separate results.
SELECT
	*
FROM
	customers;

SELECT
	*
FROM
	orders;

/*
	Get all customers along with their orders,
	but only for customers who have placed an order.
	(Only the matching data)
*/
SELECT
	c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM
	customers AS c
INNER JOIN
	orders AS o
ON
	c.id = o.customer_id;

/*
	Get all customers along with their orders,
	including those without orders.
	(Orders here as additional data)
*/
SELECT
	c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM
	customers AS c
LEFT JOIN
	orders AS o
ON
	c.id = o.customer_id;

/*
	Get all customers along with their orders,
	including orders without msthcing customers.
	(customers here as additional data)
*/
-- By right join
SELECT
	c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM
	customers AS c
RIGHT JOIN
	orders AS o
ON
	c.id = o.customer_id;

-- By left join
SELECT
	c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM
	orders AS o
LEFT JOIN
	customers AS c
ON
	o.customer_id = c.id;

/*
	Get all customers and all orders,
	even if there`s no match.
	(Everything)
*/
SELECT
	c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM
	customers AS c
FULL JOIN
	orders AS o
ON
	c.id = o.customer_id;

-- Get all customers who haven`t place any order.
-- (No match data)
SELECT
	c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM
	customers AS c
LEFT JOIN
	orders AS o
ON
	c.id = o.customer_id
WHERE
	o.customer_id IS NULL;

-- Get all orders without matching customers.
-- (No match data)
-- By right anti join
SELECT
	c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM
	customers AS c
RIGHT JOIN
	orders AS o
ON
	o.customer_id = c.id
WHERE
	c.id IS NULL;

-- By left anti join
SELECT
	c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM
	orders AS o
LEFT JOIN
	customers AS c
ON
	o.customer_id = c.id
WHERE
	c.id IS NULL;

-- Find customers without orders and orders without customers.
SELECT
	c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM
	customers AS c
FULL JOIN
	orders AS o
ON
	c.id = o.customer_id
WHERE
	c.id IS NULL
	OR
	o.customer_id IS NULL;

/*
	Get all customers along with their orders,
	but only for customers who have placed an order.
*/
-- By inner join
SELECT
	c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM
	customers AS c
INNER JOIN
	orders AS o
ON
	c.id = o.customer_id;

-- By full join
SELECT
	c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM
	customers AS c
full JOIN
	orders AS o
ON
	c.id = o.customer_id
WHERE
	c.id IS NOT NULL
	AND
	o.customer_id IS NOT NULL;

-- By left join
SELECT
	c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM
	customers AS c
left JOIN
	orders AS o
ON
	c.id = o.customer_id
WHERE
	o.customer_id IS NOT NULL;

-- Generate all possible combinations of customers and orders.
SELECT
	*
FROM
	customers
CROSS JOIN
	orders;

/*
	Using SalesDB, Retrieve a list of all orders, along with
	the related customer, product, and employee details.
	for  each order, display:
	Order ID, Customer`s name, Product name, Sales, Price, Sales person`s name.
*/
USE SalesDB;

SELECT
	O.OrderID,
	O.Sales,
	P.Price,
	C.FirstName AS CustomerFirstName,
	C.LastName AS CustomerLastName,
	E.FirstName AS SalesFirstName,
	E.LastName AS SalesLastName,
	P.Product AS ProductName
FROM
	Sales.Orders AS	O
LEFT JOIN
	Sales.Customers AS C
ON
	O.CustomerID = C.CustomerID
LEFT JOIN
	Sales.Products AS P
ON
	O.ProductID = P.ProductID
LEFT JOIN
	Sales.Employees AS E
ON
	O.SalesPersonID = E.EmployeeID;

