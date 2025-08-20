-- Calculate the percentage contribution of each pizza type to total revenue.
SELECT
    pizza_types.category,
    ROUND(SUM(order_details.quantity * pizzas.price) / total.total_sales * 100, 2) AS revenue_percentage
FROM pizza_types
JOIN pizzas ON pizzas.pizza_type_id = pizza_types.pizza_type_id
JOIN order_details ON order_details.pizza_id = pizzas.pizza_id
CROSS JOIN (
    SELECT ROUND(SUM(order_details.quantity * pizzas.price), 2) AS total_sales
    FROM order_details
    JOIN pizzas ON pizzas.pizza_id = order_details.pizza_id
) AS total
GROUP BY pizza_types.category, total.total_sales
ORDER BY revenue_percentage DESC;
