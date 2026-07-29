
SELECT
    class_id
    ,min_point
    ,max_point
    ,rank_name
    ,loyalty_points

FROM {{ref('stg_class')}}