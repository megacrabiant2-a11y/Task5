-- ==========================================
-- 1. СХЕМА ДАННЫХ (Нормализованная структура)
-- ==========================================
CREATE TABLE authors (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(50)
);

CREATE TABLE books (
    id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    genre VARCHAR(50),
    price NUMERIC(10, 2),
    author_id INT REFERENCES authors(id) ON DELETE CASCADE
);

-- ==========================================
-- 2. ВСТАВКА ДАННЫХ (Наполнение идентичным набором)
-- ==========================================
INSERT INTO authors (id, name, country) VALUES
(1, 'George Orwell', 'United Kingdom'),
(2, 'J.R.R. Tolkien', 'United Kingdom'),
(3, 'Ray Bradbury', 'USA');

INSERT INTO books (title, genre, price, author_id) VALUES
('1984', 'Dystopia', 12.99, 1),
('Animal Farm', 'Satire', 9.99, 1),
('The Hobbit', 'Fantasy', 15.50, 2),
('Fahrenheit 451', 'Sci-Fi', 11.20, 3);

-- ==========================================
-- 3. ВЫБОРКА И ПОИСК ПО АТРИБУТАМ (Фильтрация по жанру)
-- ==========================================
SELECT title, price FROM books WHERE genre = 'Dystopia';

-- ==========================================
-- 4. СЛОЖНАЯ АГРЕГАЦИЯ (Количество книг у каждого автора)
-- ==========================================
SELECT a.name AS author_name, COUNT(b.id) AS total_books
FROM authors a
LEFT JOIN books b ON a.id = b.author_id
GROUP BY a.id, a.name;
