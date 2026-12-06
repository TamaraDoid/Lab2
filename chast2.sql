SELECT *
FROM Books
WHERE publication_year BETWEEN 1990 AND 1999
AND page_count > 200;




SELECT *
FROM Authors
WHERE nationality = 'Русский'
AND surname ILIKE 'В%';




DROP TABLE IF EXISTS books_90s;

CREATE TABLE books_90s AS
SELECT
    Books.book_id,
    Books.author_id,
    Books.title,
    Books.publication_year,
    Books.page_count,
    Books.publisher,
    Authors.surname,
    Authors.first_name,
    Authors.patronymic,
    Authors.nationality,
    Authors.occupation
FROM Books
JOIN Authors
ON Books.author_id = Authors.author_id
WHERE Books.publication_year BETWEEN 1990 AND 1999
AND Books.page_count > 200;




INSERT INTO books_90s (
    book_id,
    author_id,
    title,
    publication_year,
    page_count,
    publisher,
    surname,
    first_name,
    patronymic,
    nationality,
    occupation
)
SELECT
    Books.book_id,
    Books.author_id,
    Books.title,
    Books.publication_year,
    Books.page_count,
    Books.publisher,
    Authors.surname,
    Authors.first_name,
    Authors.patronymic,
    Authors.nationality,
    Authors.occupation
FROM Books
JOIN Authors
ON Books.author_id = Authors.author_id
WHERE Books.publication_year BETWEEN 1980 AND 1989;




UPDATE books_90s
SET publication_year = 1996
WHERE publication_year = 1995;




DELETE FROM books_90s
WHERE surname ILIKE 'А%';




SELECT
    Authors.author_id,
    Authors.surname,
    Authors.first_name,
    COUNT(Books.book_id) AS books_count
FROM Authors
LEFT JOIN Books
ON Authors.author_id = Books.author_id
GROUP BY
    Authors.author_id,
    Authors.surname,
    Authors.first_name
ORDER BY Authors.surname;