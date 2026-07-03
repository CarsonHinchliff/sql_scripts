
CREATE DATABASE target_db;

CREATE DATABASE db1;

USE db1;

CREATE TABLE products
(
    id UInt64,
    name String,
    price Float64,
    created Date
)
ENGINE = MergeTree()
ORDER BY (id);

INSERT INTO products VALUES (1, 'Product A', 10.5, '2024-01-01');

CREATE DATABASE db2;

USE db2;

CREATE TABLE products
(
    id UInt64,
    name String,
    price Float64,
    created Date
)
ENGINE = MergeTree()
ORDER BY (id);

INSERT INTO products VALUES (2, 'Product B', 20.0, '2024-01-02');

CREATE DATABASE db3;

USE db3;

CREATE TABLE products
(
    id UInt64,
    name String,
    price Float64,
    created Date
)
ENGINE = MergeTree()
ORDER BY (id);

INSERT INTO products VALUES (3, 'Product C', 30.0, '2024-01-03');

-- 创建目标表（按需定义字段/索引）
CREATE TABLE target_db.products_all
(
    id UInt64,
    name String,
    price Float64,
    created Date
)
ENGINE = MergeTree()
ORDER BY (id);

-- 一次性合并多个库的同名表
INSERT INTO target_db.products_all
SELECT id, name, price, created FROM db1.products
UNION ALL
SELECT id, name, price, created FROM db2.products
UNION ALL
SELECT id, name, price, created FROM db3.products;


-- 逐个合并
CREATE TABLE target_db.products_all_2
(
    id UInt64,
    name String,
    price Float64,
    created Date
)
ENGINE = MergeTree()
ORDER BY (id);

insert into target_db.products_all_2 select * from merge('db1', 'products');

INSERT INTO target_db.products_all_2
select * from merge('db2', 'products');
INSERT INTO target_db.products_all_2
select * from merge('db3', 'products');