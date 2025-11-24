UPDATE elements
SET symbol = UPPER(LEFT(symbol,1)) || LOWER(SUBSTRING(symbol FROM 2));

