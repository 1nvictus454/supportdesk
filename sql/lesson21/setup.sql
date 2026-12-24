-- Открой в базе supportdesk. Запусти весь файл через Alt+X.
-- Данные вымышлены. Подготовка создаёт две независимые таблицы.
-- Повторный запуск пропускает занятые номера и сохраняет уже созданные индексы.
CREATE SCHEMA IF NOT EXISTS lesson21;

-- Только для показа на занятии.
CREATE TABLE IF NOT EXISTS lesson21.tickets (
    ticket_no integer PRIMARY KEY,
    client_id integer NOT NULL
);

INSERT INTO lesson21.tickets (ticket_no, client_id)
SELECT n, 1 + (n - 1) % 4000
FROM generate_series(1, 20000) AS series(n)
ON CONFLICT (ticket_no) DO NOTHING;

-- Отдельная учебная выборка для домашней работы.
CREATE TABLE IF NOT EXISTS lesson21.events (
    event_no integer PRIMARY KEY,
    ticket_no integer NOT NULL,
    author_id integer NOT NULL
);

INSERT INTO lesson21.events (event_no, ticket_no, author_id)
SELECT n, 1 + (n - 1) / 3, 1 + (n - 1) % 3000
FROM generate_series(1, 18000) AS series(n)
ON CONFLICT (event_no) DO NOTHING;

-- Обновляем сведения о распределении значений.
ANALYZE lesson21.tickets;
ANALYZE lesson21.events;

-- Проверка. Ожидается supportdesk / 20000 / 18000.
SELECT current_database() AS db,
       (SELECT COUNT(*) FROM lesson21.tickets) AS tickets,
       (SELECT COUNT(*) FROM lesson21.events) AS events;
