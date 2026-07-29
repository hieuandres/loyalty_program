SELECT CAST("Class ID" AS VARCHAR) AS class_id
, CAST("Rank_name" AS VARCHAR) AS rank_name
, CAST("Loyalty Points" AS VARCHAR) AS loyalty_points
, CAST("Min_Point" AS INTEGER) AS min_point
, CAST("Max_Point" AS INTEGER) AS max_point 
FROM {{ ref('class') }}