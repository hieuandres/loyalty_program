SELECT CAST(class_id AS varchar(2)) AS class_id
		, CAST(group_name AS VARCHAR) AS service_group
		, CAST(cashback_percent AS NUMERIC(5,2)) AS cashback_percent 
FROM {{ ref('loyalty_benefits') }}