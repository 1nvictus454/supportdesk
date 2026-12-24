-- ДЗ. Здесь только чтение. Запускай по одной команде через Ctrl+Enter.
-- 1. Какие индексы уже есть у истории? Запусти до работы и после schema.sql.
SELECT indexname, indexdef
FROM pg_indexes
WHERE schemaname = 'lesson21' AND tablename = 'events'
ORDER BY indexname;

-- 2. Поиск А. Запиши номера событий для сравнения.
SELECT event_no, author_id
FROM lesson21.events
WHERE ticket_no = 4321;

-- 3. План поиска А. Запусти дважды, запиши второй замер.
EXPLAIN ANALYZE
SELECT event_no, author_id
FROM lesson21.events
WHERE ticket_no = 4321;

-- 4. Поиск Б. Посмотри, по какому полю ищут записи.
SELECT event_no, ticket_no
FROM lesson21.events
WHERE author_id = 17;

-- После выполнения schema.sql повтори шаги 1–3 из этого файла.
