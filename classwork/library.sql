
CREATE TABLE authors (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP 
);

CREATE TABLE books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    author_id INT NOT NULL,
    published_year YEAR,
    created_at TIMESTAMP ,
    FOREIGN KEY (author_id) REFERENCES authors(author_id)
);

CREATE INDEX idx_author_id ON books(author_id);