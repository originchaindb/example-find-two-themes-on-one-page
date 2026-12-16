-- Find two themes on one page
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.stories (id TEXT PRIMARY KEY, body TEXT);

INSERT INTO unishop.stories VALUES ('A', 'moon and ocean'), ('B', 'moon and stars'), ('C', 'boats on the ocean');

SELECT id
FROM unishop.stories
WHERE body LIKE '%moon%'
ORDER BY id;

SELECT id, body
FROM unishop.stories
WHERE body LIKE '%moon%'
AND body LIKE '%ocean%';
