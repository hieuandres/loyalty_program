select 
    class_id
    ,cashback_percent
    ,service_group
    ,concat(class_id,'_',service_group) key_cashback

from {{ref('stg_loyalty_benefits')}}