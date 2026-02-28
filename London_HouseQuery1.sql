
-----------------------------Data Exploration---------------------

SELECT TOP(5) *
FROM dbo.london_houses_Analysis;

SELECT COUNT(*) AS total_row
FROM dbo.london_houses_Analysis;


---------------------Check For Null Values---------------


SELECT
    SUM(CASE WHEN lh.Address IS NULL THEN 1 ELSE 0 END) AS Address_null_values,
    SUM(CASE WHEN lh.Neighborhood IS NULL THEN 1 ELSE 0 END) AS Neighborhood_null_values,
    SUM(CASE WHEN lh.Bedrooms IS NULL THEN 1 ELSE 0 END) AS Bedrooms_null_values,
    SUM(CASE WHEN lh.Bathrooms IS NULL THEN 1 ELSE 0 END) AS Bathrooms_null_values,
    SUM(CASE WHEN lh.Square_Meters IS NULL THEN 1 ELSE 0 END) AS Square_Meters_null_values,
    SUM(CASE WHEN lh.Building_Age IS NULL THEN 1 ELSE 0 END) AS Building_Age_null_values,
    SUM(CASE WHEN lh.Garden IS NULL THEN 1 ELSE 0 END) AS Garden_null_values,
    SUM(CASE WHEN lh.Garage IS NULL THEN 1 ELSE 0 END) AS Garage_null_values,
    SUM(CASE WHEN lh.Floors IS NULL THEN 1 ELSE 0 END) AS Floors_null_values,
    SUM(CASE WHEN lh.Property_Type IS NULL THEN 1 ELSE 0 END) AS Property_Type_null_values,
    SUM(CASE WHEN lh.Heating_Type IS NULL THEN 1 ELSE 0 END) AS Heating_Type_null_values,
    SUM(CASE WHEN lh.Balcony IS NULL THEN 1 ELSE 0 END) AS Balcony_null_values,
    SUM(CASE WHEN lh.Interior_Style IS NULL THEN 1 ELSE 0 END) AS Interior_Style_null_values,
    SUM(CASE WHEN lh.Materials IS NULL THEN 1 ELSE 0 END) AS Materials_null_values,
    SUM(CASE WHEN lh.Building_Status IS NULL THEN 1 ELSE 0 END) AS Building_Status_null_values,
    SUM(CASE WHEN lh.Price IS NULL THEN 1 ELSE 0 END) AS Price_null_values,
	SUM(CASE WHEN lh.[View] IS NULL THEN 1 ELSE 0 END) AS View_null_values

FROM dbo.london_houses_Analysis lh;

-------------------------Descriptive Analysis Fo Price----------------------

SELECT AVG(Price) AVG_Price
FROM dbo.london_houses_Analysis ;

SELECT 
	  MAX(Price) MAX_Price,
	  MIN(Price) MIN_Price
FROM dbo.london_houses_Analysis;

--------------------Secound Highest Price------------------

SELECT MAX(Price) AS SecondHighestPrice
FROM dbo.london_houses_Analysis
WHERE Price < (SELECT MAX(Price) FROM dbo.london_houses_Analysis);


------------------The 10 Most Expensive Properties In London----------

SELECT TOP(10) lh.Address,lh.Neighborhood,lh.Price
FROM dbo.london_houses_Analysis lh
ORDER BY lh.Price DESC;


-------------------Average price by neighborhood------------------

SELECT lh.Neighborhood,AVG(lh.Price) AVG_Price
FROM dbo.london_houses_Analysis lh
GROUP BY lh.Neighborhood;


---------------------The Presence Of A Garden And Its Impact On Price-------------------

SELECT 
CASE
	WHEN lh.Garden = 0 THEN 'No_Garden' ELSE 'Garden' END Garden,
	AVG(lh.Price) AVG_Price
FROM dbo.london_houses_Analysis lh
GROUP BY Garden;


------------------The Garage And Its Impact-------------

SELECT 
CASE
	WHEN lh.Garage = 0 THEN 'No_Garage' ELSE 'Garage' END Garage,
	AVG(lh.Price) AVG_Price
FROM dbo.london_houses_Analysis lh
GROUP BY Garage;


-------------------Average Price Py Property Type---------------

SELECT lh.Property_Type,AVG(lh.Price) AVG_Price
FROM dbo.london_houses_Analysis lh
GROUP BY lh.Property_Type
ORDER BY AVG_Price DESC;


-----------------------View And Its Impact On Price---------------------

SELECT lh.[View],AVG(lh.Price) AVG_Price
FROM dbo.london_houses_Analysis lh
GROUP BY lh.[View]
ORDER BY AVG_Price DESC;


--------------------------Heating Type And Its Impact On Price--------------------

SELECT lh.Heating_Type,AVG(lh.Price) AVG_Price
FROM dbo.london_houses_Analysis lh
GROUP BY lh.Heating_Type
ORDER BY AVG_Price DESC;

-----------------------Average Price By Building Status-----------------

SELECT lh.Building_Status,AVG(lh.Price) AVG_Price
FROM dbo.london_houses_Analysis lh
GROUP BY lh.Building_Status
ORDER BY AVG_Price DESC;


-------------------------Average Price Depends On Interior Design And Materials------------------

SELECT
	  lh.Interior_Style,
	  lh.Materials,
	  AVG(lh.Price) AVG_Price
FROM dbo.london_houses_Analysis lh
GROUP BY lh.Interior_Style,lh.Materials
ORDER BY lh.Interior_Style;


--------------------Average Price Depends On Property Type And Neighborhood------------


SELECT
	  lh.Property_Type,
	  lh.Neighborhood,
	  AVG(lh.Price) AVG_Price
FROM dbo.london_houses_Analysis lh
GROUP BY lh.Property_Type,lh.Neighborhood
ORDER BY lh.Property_Type;



-------------------------Average Price By Area Category And Property Type--------------------

SELECT
    CASE
        WHEN Square_Meters < 80 THEN 'Small'
        WHEN Square_Meters < 150 THEN 'Medium'
        WHEN Square_Meters < 250 THEN 'Large'
        ELSE 'Luxury'
    END AS Area_Category, Property_Type, AVG(Price) AS Avg_Price
FROM dbo.london_houses_Analysis
GROUP BY
    CASE
        WHEN Square_Meters < 80 THEN 'Small'
        WHEN Square_Meters < 150 THEN 'Medium'
        WHEN Square_Meters < 250 THEN 'Large'
        ELSE 'Luxury'
    END, Property_Type
ORDER BY Avg_Price DESC;



-----------------------Average Price By Property_Type And Number Of Bedrooms--------------------

SELECT lh.Property_Type,lh.Bedrooms,AVG(Price) AVG_Price
FROM dbo.london_houses_Analysis lh
GROUP BY lh.Property_Type,lh.Bedrooms
ORDER BY AVG_Price DESC;


-------------------------Ranking The Most Expensive Properties Within Each Neighborhood-------------------

SELECT
    Neighborhood, Address, Price,
    DENSE_RANK() OVER (
        PARTITION BY Neighborhood
        ORDER BY Price DESC
    ) AS Price_Rank
FROM dbo.london_houses_Analysis;




