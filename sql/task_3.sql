-- 23 000 000 записей
CREATE TABLE orders (
    id          BIGINT PRIMARY KEY,
    user_id     BIGINT NOT NULL,
    status      VARCHAR(20) NOT NULL,  -- 'new', 'processing', 'done', 'cancelled'
    created_at  TIMESTAMP NOT NULL,
    total       DECIMAL(10, 2)
);

-- приложение выполняет такой запрос 1000 раз в минуту
SELECT * FROM orders
WHERE user_id = 42
  AND status = 'new'
ORDER BY created_at DESC
LIMIT 20;

-- Какой индекс нужно создать? 