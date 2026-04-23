-- init.sql — Полный скрипт для создания БД и тестовых данных
-- Совместим с PostgreSQL (запуск в Docker)

DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS partners;

CREATE TABLE partners (
    partner_id   SERIAL PRIMARY KEY,
    name         VARCHAR(255) NOT NULL,
    contact_person VARCHAR(255),
    email        VARCHAR(100),
    phone        VARCHAR(50),
    address      TEXT,
    created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id    SERIAL PRIMARY KEY,
    name          VARCHAR(255) NOT NULL,
    description   TEXT,
    current_price NUMERIC(10,2) NOT NULL CHECK (current_price > 0)
);

CREATE TABLE sales (
    sale_id      SERIAL PRIMARY KEY,
    partner_id   INT NOT NULL,
    product_id   INT NOT NULL,
    sale_date    DATE NOT NULL DEFAULT CURRENT_DATE,
    quantity     INT NOT NULL CHECK (quantity > 0),
    unit_price   NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    total_amount NUMERIC(12,2) GENERATED ALWAYS AS (quantity * unit_price) STORED,
    CONSTRAINT fk_sales_partner
        FOREIGN KEY (partner_id) REFERENCES partners(partner_id) ON DELETE RESTRICT,
    CONSTRAINT fk_sales_product
        FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE RESTRICT
);

CREATE INDEX idx_sales_partner ON sales(partner_id);
CREATE INDEX idx_sales_product ON sales(product_id);

INSERT INTO partners (name, contact_person, email, phone, address) VALUES
('ООО "Логистик-Плюс"', 'Иванов Иван Иванович', 'ivanov@logplus.ru', '+7(999)111-22-33', 'г. Москва, ул. Тверская, д.1'),
('ИП Смирнов А.А.', 'Смирнов Алексей', 'smirnov@delivery.ru', '+7(999)222-33-44', 'г. Санкт-Петербург, Невский пр., д.10'),
('Транспортная компания "Быстрая доставка"', 'Петрова Ольга', 'petrova@fastdel.ru', '+7(999)333-44-55', 'г. Казань, ул. Баумана, д.5');

INSERT INTO products (name, description, current_price) VALUES
('Кресло офисное "Комфорт"', 'Эргономичное кресло с подлокотниками', 12500.00),
('Стол письменный "Стандарт"', 'Стол 120x60 см, цвет дуб', 7800.00),
('Лампа настольная LED', 'Светодиодная лампа с регулировкой яркости', 3500.00);

INSERT INTO sales (partner_id, product_id, sale_date, quantity, unit_price) VALUES
(1, 1, '2024-10-01', 15, 12500.00),
(1, 2, '2024-10-05', 8, 7800.00),
(2, 1, '2024-10-10', 5, 12000.00),
(2, 3, '2024-10-12', 12, 3500.00),
(3, 2, '2024-10-15', 20, 7800.00),
(3, 3, '2024-10-20', 10, 3400.00);
