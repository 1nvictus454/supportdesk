-- Урок 20. База supportdesk, режим Auto. Запуск всего файла через Alt+X.
-- Отдельная схема для отчётов. Старые таблицы остаются на месте.
-- При повторном запуске уже занятые номера пропускаются.
CREATE SCHEMA IF NOT EXISTS lesson20_reports;

-- На занятии. Одна строка — одно назначенное обращение.
CREATE TABLE IF NOT EXISTS lesson20_reports.shift_log (
    ticket_no integer PRIMARY KEY,
    agent text NOT NULL,
    work_min integer
);

INSERT INTO lesson20_reports.shift_log (ticket_no, agent, work_min) VALUES
(11, 'Лена', 5),
(12, 'Илья', 10),
(13, 'Лена', 15),
(14, 'Дина', 10),
(15, 'Илья', 20),
(16, 'Лена', NULL)
ON CONFLICT (ticket_no) DO NOTHING;

-- Дома. Одна строка — одно поступившее обращение.
-- reply_min — минуты до первого ответа. late — готовая отметка о нарушении срока.
-- Для упражнения 1 означает опоздание, 0 — ответ вовремя, NULL — ответа ещё нет.
CREATE TABLE IF NOT EXISTS lesson20_reports.requests (
    ticket_no integer PRIMARY KEY,
    category text NOT NULL,
    channel text NOT NULL,
    reply_min integer,
    late integer
);

INSERT INTO lesson20_reports.requests (ticket_no, category, channel, reply_min, late) VALUES
(201, 'Доступ', 'почта', 10, 0),
(202, 'Оплата', 'форма', 20, 0),
(203, 'Доступ', 'почта', 30, 0),
(204, 'Документы', 'телефон', 40, 1),
(205, 'Оплата', 'почта', 40, 1),
(206, 'Доступ', 'форма', 5, 0),
(207, 'Документы', 'почта', 25, 0),
(208, 'Оплата', 'почта', 30, 0),
(209, 'Доступ', 'форма', NULL, NULL)
ON CONFLICT (ticket_no) DO NOTHING;

-- Должна появиться одна строка с именем базы и числами 6 и 9.
SELECT current_database() AS db,
       (SELECT COUNT(*) FROM lesson20_reports.shift_log) AS in_class,
       (SELECT COUNT(*) FROM lesson20_reports.requests) AS at_home;
