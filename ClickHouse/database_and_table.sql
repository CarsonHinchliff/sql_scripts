SELECT name, engine
FROM system.databases
ORDER BY name;


SELECT name, engine
FROM system.databases
WHERE name = 'mysql_bookstore_db';


SHOW CREATE TABLE db_01.otel_logs_merged;