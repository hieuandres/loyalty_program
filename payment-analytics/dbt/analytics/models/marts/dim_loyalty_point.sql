SELECT
    service_group,
	
    CAST(
        LEFT(
            point_mechanism,
            POSITION(' points' IN point_mechanism) - 1
        ) AS INTEGER
    ) AS point_per_1000_vnd,

    CAST(
        REGEXP_REPLACE(maximum_point_per_trans, '[^0-9]', '', 'g')
        AS INTEGER
    ) AS max_point


FROM {{ref('stg_loyalty_points')}}
