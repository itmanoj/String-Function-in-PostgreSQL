CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price NUMERIC(10, 2),
    quantity INT,
    added_date DATE,
    discount_rate NUMERIC(5, 2)
);

INSERT INTO products (product_name, category, price, quantity, added_date, discount_rate) VALUES
('Laptop', 'Electronics', 75000.50, 10, '2024-01-15', 10.00),
('Smartphone', 'Electronics', 45000.99, 25, '2024-02-20', 5.00),
('Headphones', 'Accessories', 1500.75, 50, '2024-03-05', 15.00),
('Office Chair', 'Furniture', 5500.00, 20, '2023-12-01', 20.00),
('Desk', 'Furniture', 8000.00, 15, '2023-11-20', 12.00),
('Monitor', 'Electronics', 12000.00, 8, '2024-01-10', 8.00),
('Printer', 'Electronics', 9500.50, 5, '2024-02-01', 7.50),
('Mouse', 'Accessories', 750.00, 40, '2024-03-18', 10.00),
('Keyboard', 'Accessories', 1250.00, 35, '2024-03-18', 10.00),
('Tablet', 'Electronics', 30000.00, 12, '2024-02-28', 5.00);

SELECT * FROM products;


-- Get all Catagory in uppercase

Select Upper (category) As category_Capital From products


-- Get all Catagory in Lowercasee

Select Lower (category) As category_Capital From products  

-- Join Product_name and Category text with hypen 

Select Concat(product_name,'-',category) As product_details
From products

-- Exters the first 5 characters from product_name
Select Substring(product_name, 1,5) As short_name
From products

-- Count Product Length

Select product_name, Length(product_name) As count_of_characters
From products

-- Remove leading and trailing spaces from string
Select Trim(' Monitor   ') As trim_text

Select Length (Trim(' Monitor   ')) As trim_text

Select Length ('   Monitor   ') As trim_text

-- Replace the word phone with "device" in product name

Select Replace(product_name, 'phone', 'device') As updated_name
From products

-- Get Catathe first 3 characters from Category
Select Left (category, 3) As category_Capital From products

Select Right (category, 3) As category_Capital From products