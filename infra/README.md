# Запуск учебной базы SupportDesk

## Что установлено
ОС: Windows 11 Pro 25H2
Инструменты: Docker Desktop, Docker Compose, DBeaver
Расположение проекта: Папка infra в корне репозитория с файлами compose.yaml и check-db.sql.

## Первый запуск
Все команды выполняются из папки infra.

1. docker compose -p supportdesk17 up -d - запускает в фоне все сервисы из compose-файла текущей папки, объединяет их в изолированный проект с именем supportdesk17
2. docker compose -p supportdesk17 ps - Показывает список контейнеров, принадлежащих проекту supportdesk17, и их текущее состояние.
3. Дожидаемся статуса healthy - Подтверждение реальной доступности службы.
4. docker compose -p supportdesk17 logs --tail 30 db - Просматриваем логи, ожидаем database system is ready to accept connections

## Подключение из DBeaver

Host: 127.0.0.1
Port: 5433
Database: supportdesk
User: study
Password: study_only_17 # учебный пароль, только для локального окружения

## Проверка базы

В DBeaver открываем SQL Editor, далее New SQL Script.

Выполняем запрос SELECT current_database(), current_user, version(); Ctrl+Enter.

Ожидаются значения supportdesk, study, PostgreSQL 16.x.

Маркер данных: Открыл скрипт infra/check-db.sql, выполняем его (Alt+X). Последняя выборка содержит id=1, note=lesson17 saved. Это подтверждает, что база работает и скрипт выполнился.

## Остановка и повторный запуск

Остановка: docker compose -p supportdesk17 stop - останавливает контейнеры.

Повторный старт: docker compose -p supportdesk17 start - запускает существующие контейнеры.

Пересоздание: docker compose -p supportdesk17 up -d --force-recreate - пересоздает контейнеры.

## Эксперимент с данными

Маркер до и после пересоздания: Выполнил check-db.sql, увидел маркер id=1. Пересоздал контейнер. Снова выполнил запрос SELECT * FROM lesson17_probe; - маркер на месте. Это доказывает, что данные хранятся в томе pgdata, а не внутри временного контейнера.

Чистый проект: Остановил проект. Выполнил docker compose -p supportdesk17 down -v (флаг -v удаляет volume pgdata). Запустил заново (up -d). Проверил в DBeaver - запрос SELECT * FROM lesson17_probe; выдал ошибку relation "lesson17_probe" does not exist. База пустая (вернулась основная база).

## Ошибки и решения

1. Не запускалась команда docker compose -p supportdesk17 stop → проверил где нужно писать → забыл где нужно писать → спросил нейронку и она мне подсказала где писать → написал в git bash, все заработало
2. Ошибка syntax error at or near "check" → Пытался обратиться не туда → выполнил SELECT * FROM lesson17_probe → запрос выполнился успешно

## Воспроизведение без подсказки
Дата: 24.11.2026.

Что делал самостоятельно: Запускал контейнеры, останавливал и повторно запускал бд.

Что осталось непонятным: -