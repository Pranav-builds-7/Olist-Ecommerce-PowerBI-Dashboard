
USE olist_db;

-- 1. Link Orders to Customers
ALTER TABLE olist_orders_dataset
ADD CONSTRAINT fk_orders_customers
FOREIGN KEY (customer_id)
REFERENCES olist_customers_dataset(customer_id);


-- 2. Link Order Items to Orders, Products, and Sellers
ALTER TABLE olist_order_items_dataset
ADD CONSTRAINT fk_items_orders
FOREIGN KEY (order_id)
REFERENCES olist_orders_dataset(order_id),

ADD CONSTRAINT fk_items_products
FOREIGN KEY (product_id)
REFERENCES olist_products_dataset(product_id),

ADD CONSTRAINT fk_items_sellers
FOREIGN KEY (seller_id)
REFERENCES olist_sellers_dataset(seller_id);


-- 3. Link Order Payments to Orders
ALTER TABLE olist_order_payments_dataset
ADD CONSTRAINT fk_payments_orders
FOREIGN KEY (order_id)
REFERENCES olist_orders_dataset(order_id);


-- 4. Link Order Reviews to Orders
ALTER TABLE olist_order_reviews_dataset
ADD CONSTRAINT fk_reviews_orders
FOREIGN KEY (order_id)
REFERENCES olist_orders_dataset(order_id);
