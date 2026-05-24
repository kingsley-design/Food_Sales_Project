USE [Practice Area]

UPDATE food_sales_dataset
SET Product = CONCAT(
	UPPER(LEFT(LOWER(TRIM(Product)),1)),
	SUBSTRING(LOWER(TRIM(Product)),2)
)
WHERE Product IS NOT NULL;

SELECT *
FROM food_sales_dataset

UPDATE food_sales_dataset
SET Category = CONCAT(
	UPPER(LEFT(LOWER(TRIM(Category)),1)),
	SUBSTRING(LOWER(TRIM(Category)),2)
)
WHERE Category IS NOT NULL;

SELECT DISTINCT Product, Category
FROM food_sales_dataset;

UPDATE food_sales_dataset
SET Category = ''
WHERE Category IS NULL


SELECT t1.Category, t2.Category
FROM food_sales_dataset t1
JOIN food_sales_dataset t2
	ON t1.Product = t2.Product
WHERE t1.Category IS NULL
AND t2.Category IS NOT NULL

SELECT * 
FROM food_sales_dataset
WHERE Category = ''

SELECT *
FROM food_sales_dataset t1
WHERE t1.Category = ''
AND EXISTS (
    SELECT 1
    FROM food_sales_dataset t2
    WHERE t2.Product = t1.Product
    AND t2.Category != ''
);

BEGIN TRANSACTION 

UPDATE t1
SET Category = (
    SELECT TOP 1 t2.Category
    FROM food_sales_dataset t2
    WHERE t2.Product = t1.Product
      AND t2.Category != ''
)
FROM food_sales_dataset t1
WHERE t1.Category = '';

SELECT * 
FROM food_sales_dataset

COMMIT;

SELECT DISTINCT Product, Category
FROM food_sales_dataset

BEGIN TRANSACTION
UPDATE food_sales_dataset
SET Product = 'Queen`s bread'
WHERE Product = 'Queenâ€™s bread'

SELECT DISTINCT Product, Category
FROM food_sales_dataset
COMMIT;


BEGIN TRANSACTION
UPDATE food_sales_dataset
SET Price = CASE
    WHEN Product = 'Asun rice' THEN '1650'
    WHEN Product = 'Barbecue chicken' THEN '3900'
    WHEN Product = 'Beans' THEN '1500'
    WHEN Product = 'Beef' THEN '1200'
    WHEN Product = 'Beef burger' THEN '3700'
    WHEN Product = 'Black forest cake' THEN '10000'
    WHEN Product = 'Buka single' THEN '1000'
    WHEN Product = 'Caramel ice cream' THEN '2700'
    WHEN Product = 'Charcolite chicken' THEN '3900'
    WHEN Product = 'Chicken pie' THEN '1200'
    WHEN Product = 'Chin chin' THEN '1200'
    WHEN Product = 'Chocolate cake' THEN '10000'
    WHEN Product = 'Chocolate ice cream' THEN '2700'
    WHEN Product = 'Crunchy chicken' THEN '3900'
    WHEN Product = 'Doughnut' THEN '800'
    WHEN Product = 'Egusi soup' THEN '2500'
    WHEN Product = 'Fantasy roll' THEN '500'
    WHEN Product = 'Fish' THEN '3000'
    WHEN Product = 'Fried rice' THEN '1650'
    WHEN Product = 'Fruit bread' THEN '1400'
    WHEN Product = 'Fruit cake' THEN '10000'
    WHEN Product = 'Jollof rice' THEN '1650'
    WHEN Product = 'Jumbo roll' THEN '1400'
    WHEN Product = 'Kpomo' THEN '1000'
    WHEN Product = 'Local jollof rice' THEN '2000'
    WHEN Product = 'Macaroni' THEN '1500'
    WHEN Product = 'Meat pie' THEN '1200'
    WHEN Product = 'Meaty rice' THEN '2000'
    WHEN Product = 'Mint ice cream' THEN '2700'
    WHEN Product = 'Moi moi' THEN '1000'
    WHEN Product = 'Ofada rice' THEN '2950'
    WHEN Product = 'Party jollof rice' THEN '1500'
    WHEN Product = 'Queen`s bread' THEN '1400'
    WHEN Product = 'Red velvet cake' THEN '10000'
    WHEN Product = 'Rock buns' THEN '500'
    WHEN Product = 'Sausage roll' THEN '800'
    WHEN Product = 'Scones' THEN '800'
    WHEN Product = 'Sliced bread' THEN '1400'
    WHEN Product = 'Spaghetti' THEN '1500'
    WHEN Product = 'Strawberry ice cream' THEN '2700'
    WHEN Product = 'Tube bread' THEN '1400'
    WHEN Product = 'Turkey' THEN '7000'
    WHEN Product = 'Ukwa' THEN '2950'
    WHEN Product = 'Vanilla cake' THEN '10000'
    WHEN Product = 'Vanilla ice cream' THEN '2700'
    WHEN Product = 'Vegetable soup' THEN '2500'
    WHEN Product = 'White rice and stew' THEN '1900'
    WHEN Product = 'Yam and egg sauce' THEN '2950'
    WHEN Product = 'Yamarita' THEN '1650'
ELSE Category
END
COMMIT;

SELECT *
FROM food_sales_dataset;

SELECT *
FROM food_sales_dataset
WHERE TRY_CAST(Quantity AS INT) IS NULL
      AND Quantity IS NOT NULL;

BEGIN TRANSACTION
UPDATE food_sales_dataset
SET Quantity = 
    CASE 
        WHEN LOWER(LTRIM(RTRIM(Quantity))) = 'one' THEN 1
        WHEN LOWER(LTRIM(RTRIM(Quantity))) = 'two' THEN 2
        WHEN LOWER(LTRIM(RTRIM(Quantity))) = 'three' THEN 3
        WHEN LOWER(LTRIM(RTRIM(Quantity))) = 'four' THEN 4
        WHEN LOWER(LTRIM(RTRIM(Quantity))) = 'five' THEN 5
        ELSE Quantity
    END;

SELECT *
FROM food_sales_dataset;

COMMIT;

ALTER TABLE food_sales_dataset
ALTER COLUMN Quantity INT

ALTER TABLE food_sales_dataset 
ALTER COLUMN Price INT

UPDATE food_sales_dataset
SET Total = Price * Quantity

UPDATE food_sales_dataset
SET Order_Date = TRY_CONVERT(DATE, Order_Date, 101);

ALTER TABLE food_sales_dataset
ALTER COLUMN Order_Date DATE

SELECT *
FROM food_sales_dataset