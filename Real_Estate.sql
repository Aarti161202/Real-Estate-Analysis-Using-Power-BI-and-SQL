CREATE DATABASE IndianRealEstate;

USE IndianRealEstate;
USE IndianRealEstate;

SELECT *
FROM real_estate_listings;

# Q1. How many total properties are present in the dataset?

SELECT COUNT(*) AS Total_Properties
FROM real_estate_listings;

	# Insight: The dataset provides 1,000 property listings for market analysis.

# Q2. How many cities are covered in the dataset?

SELECT COUNT(DISTINCT city) AS Total_Cities
FROM real_estate_listings;

# Q3. Check missing values and duplicate property IDs.

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT property_id) AS Unique_IDs,
    COUNT(*) - COUNT(city) AS Missing_Cities,
    COUNT(*) - COUNT(price_inr) AS Missing_Prices
FROM real_estate_listings;

    # Insight: No missing values in the checked fields and no duplicate property IDs.
    
# Q4. Which city has the highest number of property listings?   

 SELECT
    city,
    COUNT(*) AS Total_Listings
FROM real_estate_listings
GROUP BY city
ORDER BY Total_Listings DESC;

# Insight: Bangalore has the highest number of property listings.

# Q5. Which city has the highest average property price?

SELECT
    city,
    ROUND(AVG(CAST(price_inr AS FLOAT)), 2)
        AS Average_Property_Price
FROM real_estate_listings
GROUP BY city
ORDER BY Average_Property_Price DESC;
    
 # Insight: Mumbai has the highest average property price.
 
 # Q6. Which city has the highest average price per square foot?
 
 SELECT
    city,
    ROUND(AVG(CAST(price_per_sqft_inr AS FLOAT)), 2)
        AS Average_Price_Per_Sqft
FROM real_estate_listings
GROUP BY city
ORDER BY Average_Price_Per_Sqft DESC;

# Answer: Mumbai has the highest average price at approximately ₹38,734 per sq.ft.

# Q7. Which property type has the highest number of listings?

SELECT
    property_type,
    COUNT(*) AS Total_Properties
FROM real_estate_listings
GROUP BY property_type
ORDER BY Total_Properties DESC;

# Answer: Apartments have the highest number of listings, with 216 properties.

# Q8. Find the top 10 properties with the highest rental yield.

SELECT
    property_id,
    city,
    district,
    property_type,
    price_inr,
    annual_rental_yield_pct
FROM real_estate_listings
ORDER BY annual_rental_yield_pct DESC;

 # Answer: The highest rental yield is 5.00%, belonging to property PROP00958 in Dwarka, Delhi.
 
 # Q9. What is the average property price based on property age?
 
 SELECT
    CASE
        WHEN age_years <= 5 THEN '0-5 Years'
        WHEN age_years <= 10 THEN '6-10 Years'
        WHEN age_years <= 20 THEN '11-20 Years'
        ELSE '21+ Years'
    END AS Property_Age,
    COUNT(*) AS Total_Properties,
    ROUND(AVG(CAST(price_inr AS FLOAT)), 2)
        AS Average_Price
FROM RealEstateListings
GROUP BY
    CASE
        WHEN age_years <= 5 THEN '0-5 Years'
        WHEN age_years <= 10 THEN '6-10 Years'
        WHEN age_years <= 20 THEN '11-20 Years'
        ELSE '21+ Years'
    END;
    
# Q10. Which city has the most available properties?

SELECT
    city,
    COUNT(*) AS Available_Properties
FROM real_estate_listings
WHERE status = 'Available'
GROUP BY city
ORDER BY Available_Properties DESC;

# Answer: Mumbai has the most available properties, with 111 listings.

# Q11. What is the average number of days properties stay on the market?
 
SELECT
    status,
    ROUND(AVG(CAST(days_on_market AS FLOAT)), 2)
        AS Average_Days
FROM real_estate_listings
GROUP BY status; 

# Q12. Which districts have the highest average property prices?

SELECT
    city,
    district,
    COUNT(*) AS Total_Properties,
    ROUND(AVG(CAST(price_inr AS FLOAT)), 2)
        AS Average_Price
FROM real_estate_listings
GROUP BY city, district
ORDER BY Average_Price DESC;

# Q13. Which properties have the highest estimated 5-year ROI?

SELECT 
    property_id,
    city,
    property_type,
    price_inr,
    estimated_roi_5yr_pct
FROM real_estate_listings
ORDER BY estimated_roi_5yr_pct DESC;

# Q14. How many properties were listed each month?

SELECT
    YEAR(listing_date) AS Listing_Year,
    MONTH(listing_date) AS Listing_Month,
    COUNT(*) AS Total_Listings
FROM real_estate_listings
GROUP BY
    YEAR(listing_date),
    MONTH(listing_date)
ORDER BY
    Listing_Year,
    Listing_Month;