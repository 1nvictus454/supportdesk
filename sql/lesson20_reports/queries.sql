-- 1. Сколько минут в среднем клиенты ждали первого ответа и сколько ответов уже дали?
SELECT COUNT(reply_min) as answers_count,
AVG (reply_min) as avg_reply_min
FROM lesson20_reports.requests;

-- 2. Какие категории обращений встречались чаще всего?
SELECT category, count (*) as requests_count
FROM lesson20_reports.requests
Group by category
ORDER by requests_count desc;

-- 3. По каким каналам уже ответили хотя бы на два обращения?
SELECT channel, count (reply_min) as answers_count
FROM lesson20_reports.requests
where reply_min is not NULL
Group by channel
having count (reply_min) >= 2
ORDER by answers_count desc;

-- 4. Какой процент первых ответов дали с опозданием?
SELECT AVG (late)*100 as late_percent
FROM lesson20_reports.requests
WHERE late IS NOT NULL;


-- 5. В каких обращениях первого ответа ждали дольше всего?ч
SELECT ticket_no, reply_min
FROM lesson20_reports.requests
where reply_min = (select MAX (reply_min) FROM lesson20_reports.requests)
ORDER by ticket_no;
