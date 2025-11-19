CREATE TABLE products (
      id SERIAL PRIMARY KEY,
      name VARCHAR(100) NOT NULL,
      price NUMERIC(10,2) NOT NULL,
      last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


INSERT INTO products (name, price)
VALUES
    ('iPhone 15 Pro', 28990000),
    ('Samsung Galaxy S24', 21990000),
    ('MacBook Air M2', 27990000),
    ('Apple Watch Series 9', 10990000),
    ('AirPods Pro 2', 5990000);

create or replace function update_last_modified()
returns trigger
language plpgsql
as $$
    begin
         NEW.last_modified := now();
         return NEW;
    end;
$$;

create or replace trigger trg_update_last_modified BEFORE UPDATE ON products
    FOR EACH ROW
    EXECUTE FUNCTION update_last_modified();

update products
set name = 'iPhone 15 Pro Maxsssssss'
where id = 1;

select * from products where id = 1;