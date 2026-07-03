
declare @JsonData table(
    Id INT PRIMARY KEY IDENTITY(1,1),
    JsonContent NVARCHAR(MAX)
);

INSERT INTO @JsonData (JsonContent)
VALUES
(N'{"Name": "Smartphone", "Price": 999.99, "Category": "Electronics"}'),
(N'{"Name": "Laptop", "Price": 1499.99, "Category": "Electronics"}'),
(N'{"Name": "Coffee Maker", "Price": 49.99, "Category": "Home Appliances"}'),
(N'{"Name": "Blender", "Price": 29.99, "Category": "Home Appliances"}');

declare @Products table(
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100),
    Price DECIMAL(10, 2),
    Category NVARCHAR(50)
);

--INSERT INTO @Products (Name, Price, Category)
--SELECT
--    j.Name,
--    j.Price,
--    j.Category
--FROM
--    @JsonData d
--CROSS APPLY
--    OPENJSON(d.JsonContent)
--    WITH (
--        Name NVARCHAR(100) '$.Name',
--        Price DECIMAL(10, 2) '$.Price',
--        Category NVARCHAR(50) '$.Category'
--    ) j;

SELECT
    j.Name,
    j.Price,
    j.Category
FROM
    @JsonData d
CROSS APPLY
    OPENJSON(d.JsonContent)
    WITH (
        Name NVARCHAR(100) '$.Name',
        Price DECIMAL(10, 2) '$.Price',
        Category NVARCHAR(50) '$.Category'
    ) j;

select * from @Products