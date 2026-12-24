-- А. Зачем нужен первый индекс?
-- Часто ищут все события одного обращения (поиск А: история карточки).
CREATE INDEX IF NOT EXISTS events_ticket_idx
ON lesson21.events (ticket_no);

-- Б. Зачем нужен второй индекс?
-- Часто ищут все события одного сотрудника (поиск Б: действия сотрудника).
CREATE INDEX IF NOT EXISTS events_author_idx
ON lesson21.events (author_id);