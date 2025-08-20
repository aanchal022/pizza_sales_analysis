CREATE DATABASE pizzapalace;
USE pizzapalace;
CREATE TABLE order_details(
order_details_id int not null primary key,
order_id int not null,
pizza_id text not null,
quantity int not null
);
