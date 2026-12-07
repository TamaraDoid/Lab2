-- Выбрать все книги, выпущенные в 90-годах, объемом более 200 страниц.--
SELECT * FROM Books
WHERE publication_year BETWEEN 1990 AND 1999
AND page_count > 200;



-- Выбрать всех отечественных авторов с фамилией на букву "В" --
SELECT * FROM Authors
WHERE nationality = 'Русский'
AND surname LIKE 'В%';



-- Создать таблицу, содержащую данные 1 запроса с указанием авторов. --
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
INTO Books_90s
FROM Books
JOIN Authors
ON Books.author_id = Authors.author_id
WHERE Books.publication_year BETWEEN 1990 AND 1999
AND Books.page_count > 200;



-- Добавить в созданную таблицу книги, выпущенные в 80-годах --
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
WHERE Books.publication_year BETWEEN 1980 AND 1989
AND NOT EXISTS (
    SELECT 1
    FROM books_90s
    WHERE books_90s.book_id = Books.book_id
);



-- В созданной таблице для всех книг 1995 года изменить год издания на 1996 --
UPDATE books_90s
SET publication_year = 1996
WHERE publication_year = 1995;



-- Удалить из созданной таблицы записи для всех книг, фамилии авторов которых начинаются на букву "А" --
DELETE FROM books_90s
WHERE surname LIKE 'А%';



-- Посчитать, сколько книг каждого автора хранится в библиотеке --
SELECT
    Authors.author_id,
    Authors.surname,
    Authors.first_name,
    COUNT(Books.book_id) AS books_count
FROM Authors
JOIN Books
ON Authors.author_id = Books.author_id
GROUP BY
    Authors.author_id,
    Authors.surname,
    Authors.first_name
ORDER BY Authors.surname;
