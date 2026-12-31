USE bookstoredb;

# SHOW COLUMNS FROM bookstoreDB.authors

# ALTER TABLE books
# ADD email VARCHAR(255)

ALTER TABLE books
DROP COLUMN title;

ALTER TABLE books
DROP title;

ALTER TABLE authors
ADD email VARCHAR(255);

ALTER TABLE categories
RENAME TO bookstoreDB.categories;


ALTER TABLE books
MODIFY COLUMN category_id INT NOT NULL ;

SHOW COLUMNS FROM books;
# SHOW TABLES ;

SHOW COLUMNS FROM authors;

USE bookstoredb;

INSERT INTO books(title, isbn, author_id, category_id)
VALUES ("nameless", "nameless4323", 1,1),("namefull", "namrfu", 1,1);

SELECT *
FROM books;

