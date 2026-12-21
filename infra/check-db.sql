SELECT current_database(), current_user, version();
CREATE TABLE IF NOT EXISTS lesson17_probe (
    id integer PRIMARY KEY,
    note text NOT NULL
);
INSERT INTO lesson17_probe (id, note) VALUES (1, 'lesson17 saved')
ON CONFLICT (id) DO NOTHING;
SELECT * FROM lesson17_probe;
