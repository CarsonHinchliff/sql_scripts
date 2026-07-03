


CREATE DATABASE mysql_bookstore_db
ENGINE = MySQL('192.168.0.4:3306', 'bookstore', 'root', 'sa1234')
SETTINGS enable_compression = 1;



-- 创建一个代理表（直接读取 MongoDB collection）
CREATE TABLE mongo_bookstore_books
ENGINE = MongoDB('mongodb://192.168.0.4:27017', 'bookstore', 'books');

-- 创建本地表用于存储迁移后的数据（按需定义列和主键/排序键）
CREATE TABLE books_local
(
    _id String,
    title String,
    author String,
    price Float64
)
ENGINE = MergeTree()
ORDER BY (_id);

-- 将数据从 Mongo 代理表复制到本地表（一次性迁移）
INSERT INTO books_local
SELECT _id, title, author, price FROM mongo_bookstore_books;

-- mysql
-- SELECT * FROM mysql('192.168.0.4:3306', 'bookstore', (SELECT * from abpusers), 'root', 'sa1234');
SELECT * FROM mysql('192.168.0.4:3306', 'bookstore', 'abpusers', 'root', 'sa1234') LIMIT 100;


-- -- redis
-- SELECT * FROM redis(
--     '192.168.0.4:6379',
--     'key',
--     'key String, v1 String, v2 UInt32'
-- ) LIMIT 100;


-- INSERT INTO TABLE FUNCTION redis(
--     '192.168.0.4:6379',
--     'key',
--     'key String, v1 String, v2 UInt32') values ('1123', '4441', 1);


-- partition
CREATE TABLE default.otel_logs
(
    ServiceName String,
    SeverityText String,
    Timestamp DateTime,
    TraceId String,
    LogAttributes Map(String, String),
    Body String,
    SeverityNumber UInt8,
    Status UInt16,
    RequestProtocol String,
    RunTime UInt32,
    UserAgent String,
    Referer String,
    RemoteUser String,
    RequestType String,
    RequestPath String,
    RemoteAddress IPv4,
    RefererDomain String,
)
ENGINE = MergeTree
PARTITION BY toDate(Timestamp)
ORDER BY (ServiceName, SeverityText, toUnixTimestamp(Timestamp), TraceId)

insert into default.otel_logs(ServiceName, SeverityText, Timestamp, TraceId)
 values ('service1', 'INFO', '2024-06-01 12:00:00', 'trace1'),
        ('service2', 'ERROR', '2024-06-01 13:00:00', 'trace2'),
        ('service1', 'INFO', '2024-06-02 12:00:00', 'trace3'),
        ('service2', 'ERROR', '2024-06-02 13:00:00', 'trace4'),
        ('service1', 'INFO', '2024-06-03 12:00:00', 'trace5'),
        ('service2', 'ERROR', '2024-06-03 13:00:00', 'trace6');


SELECT Timestamp::Date AS day,
         count() AS c
FROM otel_logs
GROUP BY day
ORDER BY c DESC


SELECT DISTINCT partition
FROM system.parts
WHERE `table` = 'otel_logs'


CREATE TABLE otel_logs_archive AS otel_logs

--move data to archive table
-- ALTER TABLE otel_logs
--         (MOVE PARTITION tuple('2024-06-01') TO TABLE otel_logs_archive

ALTER TABLE otel_logs
    MOVE PARTITION tuple('2024-06-01') TO TABLE otel_logs_archive;


--confirm data has been moved
SELECT
        Timestamp::Date AS day,
        count() AS c
FROM otel_logs
GROUP BY day
ORDER BY c DESC


SELECT Timestamp::Date AS day,
        count() AS c
FROM otel_logs_archive
GROUP BY day
ORDER BY c DESC


ALTER TABLE otel_logs_archive
        (DROP PARTITION tuple('2024-06-01'))

SELECT
        Timestamp::Date AS day,
        count() AS c
FROM otel_logs
GROUP BY day
ORDER BY c DESC


-- view
CREATE TABLE default.otel_logs_v2
(
        `Body` String,
        `Timestamp` DateTime,
        `ServiceName` LowCardinality(String),
        `Status` UInt16,
        `RequestProtocol` LowCardinality(String),
        `RunTime` UInt32,
        `UserAgent` String,
        `Referer` String,
        `RemoteUser` String,
        `RequestType` LowCardinality(String),
        `RequestPath` String,
        `RemoteAddress` IPv4,
        `RefererDomain` String,
        `RequestPage` String,
        `SeverityText` LowCardinality(String),
        `SeverityNumber` UInt8
)
ENGINE = MergeTree
ORDER BY (ServiceName, Timestamp)

CREATE MATERIALIZED VIEW otel_logs_mv TO otel_logs_v2 AS
SELECT
        Body,
        Timestamp::DateTime AS Timestamp,
        ServiceName,
        LogAttributes['status']::UInt16 AS Status,
        LogAttributes['request_protocol'] AS RequestProtocol,
        LogAttributes['run_time'] AS RunTime,
        LogAttributes['user_agent'] AS UserAgent,
        LogAttributes['referer'] AS Referer,
        LogAttributes['remote_user'] AS RemoteUser,
        LogAttributes['request_type'] AS RequestType,
        LogAttributes['request_path'] AS RequestPath,
        LogAttributes['remote_addr'] AS RemoteAddress,
        domain(LogAttributes['referer']) AS RefererDomain,
        path(LogAttributes['request_path']) AS RequestPage,
        multiIf(Status::UInt64 > 500, 'CRITICAL', Status::UInt64 > 400, 'ERROR', Status::UInt64 > 300, 'WARNING', 'INFO') AS SeverityText,
        multiIf(Status::UInt64 > 500, 20, Status::UInt64 > 400, 17, Status::UInt64 > 300, 13, 9) AS SeverityNumber
FROM otel_logs


ALTER TABLE otel_logs_v2
        (ADD COLUMN `Size` UInt64 DEFAULT JSONExtractUInt(Body, 'size'))


SELECT Size
FROM otel_logs_v2
LIMIT 5


-- modify view
ALTER TABLE otel_logs_mv
        MODIFY QUERY
SELECT
        Body,
        Timestamp::DateTime AS Timestamp,
        ServiceName,
        LogAttributes['status']::UInt16 AS Status,
        LogAttributes['request_protocol'] AS RequestProtocol,
        LogAttributes['run_time'] AS RunTime,
        LogAttributes['size'] AS Size,
        LogAttributes['user_agent'] AS UserAgent,
        LogAttributes['referer'] AS Referer,
        LogAttributes['remote_user'] AS RemoteUser,
        LogAttributes['request_type'] AS RequestType,
        LogAttributes['request_path'] AS RequestPath,
        LogAttributes['remote_addr'] AS RemoteAddress,
        domain(LogAttributes['referer']) AS RefererDomain,
        path(LogAttributes['request_path']) AS RequestPage,
        multiIf(Status::UInt64 > 500, 'CRITICAL', Status::UInt64 > 400, 'ERROR', Status::UInt64 > 300,                 'WARNING', 'INFO') AS SeverityText,
        multiIf(Status::UInt64 > 500, 20, Status::UInt64 > 400, 17, Status::UInt64 > 300, 13, 9) AS SeverityNumber
FROM otel_logs




insert into default.otel_logs_v2 (Body, Timestamp, ServiceName, Status, RequestProtocol, RunTime, UserAgent, Referer, RemoteUser, RequestType, RequestPath, RemoteAddress, RefererDomain, RequestPage)
values ('{"size": 123}', '2024-06-04 12:00:00', 'service1', 200, 'HTTP', 100, 'Mozilla/5.0', 'https://example.com', 'user1', 'GET', '/api/data', '192.168.1.1', 'example.com', '/api/data'),
         ('{"size": 456}', '2024-06-04 13:00:00', 'service2', 404, 'HTTP', 200, 'Mozilla/5.0', 'https://example.com', 'user2', 'POST', '/api/data', '192.168.1.2', 'example.com', '/api/data');
        



SELECT Status, count() AS c
FROM merge('otel_logs[_v2]')
--FROM merge('otel_logs_v[2|3]')
GROUP BY Status
ORDER BY c DESC
LIMIT 5


CREATE TABLE otel_logs_merged
ENGINE = Merge('default', 'otel_logs_v[2|3]')

SELECT Status, count() AS c
FROM otel_logs_merged
GROUP BY Status
ORDER BY c DESC
LIMIT 5


CREATE TABLE otel_logs_merged_temp
ENGINE = Merge('default', 'otel_logs_v[2|3|4]');

-- exchange 不识别
-- EXCHANGE TABLE otel_logs_merged_temp AND otel_logs_merged;

-- 如果 otel_logs_merged 已存在，原子交换表名
-- RENAME TABLE
--     default.otel_logs_merged TO default.otel_logs_merged_old,
--     default.otel_logs_merged_temp TO default.otel_logs_merged,
--     default.otel_logs_merged_old TO default.otel_logs_merged_temp;
RENAME TABLE
    default.otel_logs_merged TO default.otel_logs_merged_old,
    default.otel_logs_merged_temp TO default.otel_logs_merged,
    default.otel_logs_merged_old TO default.otel_logs_merged_temp;

SELECT Status, count() AS c
FROM otel_logs_merged
GROUP BY Status
ORDER BY c DESC
LIMIT 5


SELECT * FROM otel_logs_merged_temp;