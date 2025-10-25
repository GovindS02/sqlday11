
CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP 
);

CREATE TABLE books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    book_name VARCHAR(200) NOT NULL,
    category_id INT NOT NULL,
    author VARCHAR(100),
    published_year YEAR,
    created_at TIMESTAMP ,
    FOREIGN KEY (category_id) REFERENCES categories(category_id) 
);

CREATE INDEX idx_book_name ON books(book_name);

SHOW INDEXES FROM books;