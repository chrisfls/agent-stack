CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users (id),
    customer TEXT NOT NULL,
    total NUMERIC(12, 2) NOT NULL
);
