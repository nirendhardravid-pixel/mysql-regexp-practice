# MySQL REGEXP Practice

Hands-on practice with **regular expressions in MySQL**: searching, filtering and validating text such as names, email addresses and phone numbers.

![MySQL](https://img.shields.io/badge/MySQL-8.0%2B-4479A1?logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-orange)
![Topic](https://img.shields.io/badge/Topic-Regex-success)

## Contents

- [Topics Covered](#topics-covered)
- [Quick Reference](#quick-reference)
- [Sample Data](#sample-data)
- [Example Queries](#example-queries)
- [How to Practice](#how-to-practice)
- [Things to Watch Out For](#things-to-watch-out-for)

## Topics Covered

- Matching text with `REGEXP` and `REGEXP_LIKE()`
- Anchoring patterns to the start (`^`) and end (`$`) of a value
- Character classes such as `[A-Z]` and `[0-9]`
- Repeated and optional characters with `*`, `+`, `?` and `{n}`
- Filtering and validating records with `REGEXP` and `NOT REGEXP`

## Quick Reference

| Pattern  | Meaning                          | Example      |
|----------|----------------------------------|--------------|
| `^`      | Start of the value               | `^a`         |
| `$`      | End of the value                 | `a$`         |
| `.`      | Any single character             | `a.c`        |
| `[abc]`  | Any one of the listed characters | `^[aeiou]`   |
| `[^abc]` | Any character not listed         | `[^0-9]`     |
| `[0-9]`  | Any digit                        | `[0-9]+`     |
| `*`      | Zero or more                     | `ab*`        |
| `+`      | One or more                      | `ab+`        |
| `?`      | Zero or one                      | `sh?iva`     |
| `{n}`    | Exactly n times                  | `[0-9]{10}`  |
| `a\|b`   | Either `a` or `b`                | `gmail\|yahoo` |

## Sample Data

```sql
CREATE TABLE contacts (
    id    INT PRIMARY KEY,
    name  VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(20)
);

INSERT INTO contacts (id, name, email, phone) VALUES
    (1, 'Arun',    'arun@gmail.com',    '9876543210'),
    (2, 'priya',   'priya.k@yahoo.com', '8765432109'),
    (3, 'Shiva',   'shiva@company',     '12345'),
    (4, 'Siva',    'siva99@gmail.com',  '7012345678'),
    (5, 'Karthik', 'karthik.gmail.com', '98765 43210');
```

## Example Queries

### Names

```sql
-- Starts with 'a'  ->  Arun
SELECT name FROM contacts WHERE name REGEXP '^a';

-- Ends with 'a'  ->  priya, Shiva, Siva
SELECT name FROM contacts WHERE name REGEXP 'a$';

-- Starts with a capital letter  ->  Arun, Shiva, Siva, Karthik
SELECT name FROM contacts WHERE REGEXP_LIKE(name, '^[A-Z]', 'c');

-- Optional 'h'  ->  Shiva, Siva
SELECT name FROM contacts WHERE name REGEXP '^sh?iva$';
```

### Email Addresses

```sql
-- Basic email format check  ->  ids 1, 2, 4
SELECT * FROM contacts
WHERE email REGEXP '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$';

-- Gmail addresses only  ->  ids 1, 4
SELECT * FROM contacts WHERE email REGEXP '@gmail\\.com$';

-- Contains one or more digits  ->  id 4
SELECT * FROM contacts WHERE email REGEXP '[0-9]+';
```

### Phone Numbers

```sql
-- Valid 10-digit Indian mobile format  ->  ids 1, 2, 4
SELECT * FROM contacts WHERE phone REGEXP '^[6-9][0-9]{9}$';

-- Invalid numbers  ->  ids 3, 5
SELECT * FROM contacts WHERE phone NOT REGEXP '^[6-9][0-9]{9}$';
```

## How to Practice

1. Clone this repository, or download the SQL file.
2. Open it in MySQL Workbench or any SQL editor connected to MySQL.
3. Run the `CREATE TABLE` and `INSERT` statements to load the data.
4. Run each query and check which rows it returns.
5. Change the pattern and compare the results.

## Things to Watch Out For

- **Case sensitivity:** with a case-insensitive collation (the usual default), `REGEXP '^[A-Z]'` also matches lowercase letters. Use `REGEXP_LIKE(column, pattern, 'c')` for a case-sensitive match.
- **Escaping:** to match a literal dot, write `\\.` inside a MySQL string.
- **Partial matches:** `REGEXP` matches anywhere in the value. Use both `^` and `$` to check the whole value.
- **NULL values:** neither `REGEXP` nor `NOT REGEXP` returns rows where the column is `NULL`.

## Tools Used

- MySQL 8.0+
- SQL
- Regular Expressions (Regex)
