SELECT CAST("Service Group" AS VARCHAR) AS service_group
		, CAST("Point Mechanism" AS VARCHAR) AS point_mechanism
		, CAST("Maximum Point Per Trans" AS VARCHAR) AS maximum_point_per_trans 
FROM {{ ref('loyalty_points') }}