USE p2

WITH CTE1 AS (

SELECT 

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

