
USE p2

-- Leg_Count for each STEP

SELECT 
    MANIFEST_TRACKING_NUMBER,
    COUNT(*) AS Leg_Count
INTO dbo.Manifest_LegCount
FROM dbo.EM_TRANSPORTER
GROUP BY MANIFEST_TRACKING_NUMBER;

-- CTE FOR EACH STEP


WITH CTE1 AS (

SELECT 
    
    emm.MANIFEST_TRACKING_NUMBER,
    CASE
    WHEN TRY_CONVERT(FLOAT, emm.TOTAL_QUANTITY_TONS) >= 0 AND TRY_CONVERT(FLOAT, emm.TOTAL_QUANTITY_TONS) < 1 THEN '0-1 ton'
    WHEN TRY_CONVERT(FLOAT, emm.TOTAL_QUANTITY_TONS) < 5 THEN '1-5 tons'
    WHEN TRY_CONVERT(FLOAT, emm.TOTAL_QUANTITY_TONS) < 20 THEN '5-20 tons'
    WHEN TRY_CONVERT(FLOAT, emm.TOTAL_QUANTITY_TONS) >= 20 THEN '20+ tons'
    ELSE 'Unknown'
    END AS Quantity_Bands ,

    CASE 
    WHEN mlc.Leg_Count > 1 THEN 'Multi-leg' 
    ELSE 'Single-leg' 
    END AS Leg_Type,

    emm.REJECTION AS Rejection,
    emm.SHIPPED_DATE AS SHIPPED_DATE,
    emm.RECEIVED_DATE AS RECEIVED_DATE

FROM EM_MANIFEST emm
JOIN Manifest_LegCount mlc
ON emm.MANIFEST_TRACKING_NUMBER = mlc.MANIFEST_TRACKING_NUMBER 

)


-- STEP 1 : Rejection rate by leg-count × quantity band


SELECT 

    Quantity_Bands ,
    Leg_Type,
    COUNT(*) AS Total_Shipment,

    SUM(
    CASE WHEN Rejection = 'Y' THEN 1
    ELSE 0
    END ) AS Rejection_Count,

    ROUND(TRY_CONVERT(FLOAT ,SUM(
    CASE WHEN Rejection = 'Y' THEN 1
    ELSE 0
    END ))/COUNT (*) * 100 ,4)AS Rejection_Rate

FROM CTE1
GROUP BY Quantity_Bands , Leg_Type
ORDER BY Quantity_Bands 


-- STEP 2 : Transit time by leg-count × quantity band


SELECT 

   Quantity_Bands ,
   Leg_Type,
   COUNT(*) AS Total_Shipment,

    AVG(
    DATEDIFF(
        DAY,
        CONVERT(DATE, SHIPPED_DATE, 112),
        CONVERT(DATE, RECEIVED_DATE, 112)
    )
    ) AS Avg_Transit_Days



FROM CTE1
GROUP BY Quantity_Bands , Leg_Type
ORDER BY Quantity_Bands


-- STEP  3 : Quantity & Waste-Type Discrepancy by Leg-Count 

SELECT * , ROUND((CAST(Quantity_Discrepency_Count AS FLOAT) / Total_Shipment_Count) * 100 ,2) AS Quantity_Discrepancy_Pct,
ROUND((CAST(Waste_Type_Discrepency_Count AS FLOAT) / Total_Shipment_Count) * 100 ,2) AS Waste_Type_Discrepancy_Pct
FROM
(

SELECT 

   Quantity_Bands ,

   Leg_Type,

   COUNT( DISTINCT c.MANIFEST_TRACKING_NUMBER) AS Total_Shipment_Count,

   COUNT(DISTINCT CASE WHEN ewl.QUANTITY_DISCREPANCY ='Y' THEN ewl.MANIFEST_TRACKING_NUMBER END) AS Quantity_Discrepency_Count ,

   COUNT(DISTINCT CASE WHEN ewl.WASTE_TYPE_DISCREPANCY ='Y' THEN ewl.MANIFEST_TRACKING_NUMBER END) AS Waste_Type_Discrepency_Count

FROM CTE1 c
LEFT JOIN EM_WASTE_LINE ewl
ON c.MANIFEST_TRACKING_NUMBER = ewl.MANIFEST_TRACKING_NUMBER 
GROUP BY Quantity_Bands , Leg_Type
) AS subquery_count1

ORDER BY Quantity_Bands

-- STEP  4 : State-level multi-leg concentration


SELECT * , ROUND(CAST(Multi_Leg_Count AS float)/Total_Shipments *100,3) AS Multi_Leg_Perct
FROM(
SELECT 
    
    emm.GENERATOR_LOCATION_STATE AS STATES,

    COUNT(* ) AS Total_Shipments,

    SUM( CASE WHEN mlc.Leg_Count > 1 THEN 1 ELSE 0 END) AS Multi_Leg_Count

FROM EM_MANIFEST emm
JOIN Manifest_LegCount mlc
ON emm.MANIFEST_TRACKING_NUMBER = mlc.MANIFEST_TRACKING_NUMBER 

GROUP BY emm.GENERATOR_LOCATION_STATE
HAVING COUNT(*) >1000 AND emm.GENERATOR_LOCATION_STATE IS NOT NULL

) AS A
ORDER BY Multi_Leg_Perct DESC


-- STEP  5 : Monthly rejection rate for python use and 3 month forecasting with both leg  type category 
 

SELECT

    YEAR(TRY_CONVERT(DATE, SHIPPED_DATE, 112)) AS Shipped_Year,

    MONTH(TRY_CONVERT(DATE, SHIPPED_DATE, 112)) AS Shipped_Month,

    COUNT(*) AS Total_Shipment,

    SUM( CASE WHEN REJECTION='Y' THEN 1 ELSE 0 END) AS Rejection_Count,
    CASE 
    WHEN mlc.Leg_Count > 1 THEN 'Multi-leg' 
    ELSE 'Single-leg' 
    END AS Leg_Type

FROM EM_MANIFEST emm
JOIN Manifest_LegCount mlc
ON emm.MANIFEST_TRACKING_NUMBER = mlc.MANIFEST_TRACKING_NUMBER 

GROUP BY YEAR(TRY_CONVERT(DATE, SHIPPED_DATE, 112)) ,
    MONTH(TRY_CONVERT(DATE, SHIPPED_DATE, 112)) ,
    CASE 
    WHEN mlc.Leg_Count > 1 THEN 'Multi-leg' 
    ELSE 'Single-leg' 
    END
HAVING YEAR(TRY_CONVERT(DATE, SHIPPED_DATE, 112)) >= 2022
   AND NOT (
        YEAR(TRY_CONVERT(DATE, SHIPPED_DATE, 112)) = 2026
        AND MONTH(TRY_CONVERT(DATE, SHIPPED_DATE, 112)) = 8
   )
ORDER BY SHIPPED_YEAR , SHIPPED_MONTH