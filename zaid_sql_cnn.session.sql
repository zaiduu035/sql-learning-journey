CREATE TABLE categories(
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR (50) NOT NULL UNIQUE,
    description TEXT
); 

CREATE TABLE products(
product_id SERIAL PRIMARY KEY,
category_id INT NOT NULL REFERENCES categories(category_id),
product_name VARCHAR(100) NOT NULL,
price NUMERIC(10, 2) NOT NULL CHECK(price>0),
product_quantity INT NOT NULL DEFAULT 0 CHECK(product_quantity>=0),
is_active BOOLEAN NOT NULL DEFAULT TRUE,
created_at DATE NOT NULL DEFAULT CURRENT_DATE
);
