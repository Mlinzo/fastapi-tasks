CREATE TABLE departments (
    id    SERIAL PRIMARY KEY,
    name  VARCHAR(100)
);

CREATE TABLE employees (
    id            SERIAL PRIMARY KEY,
    department_id INT,
    name          VARCHAR(100),
    salary        NUMERIC(10,2),
    fired_at      TIMESTAMPTZ  -- NULL если работает сейчас
);

-- Напиши запрос который вернёт отделы где средняя зарплата выше 80 000, и покажи сколько человек в каждом.

