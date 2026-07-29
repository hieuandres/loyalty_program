SELECT
    CAST("MerchantID" AS VARCHAR) AS merchant_id,
    CAST("ServiceID" AS VARCHAR) AS service_id,
    CAST("Service Group" AS VARCHAR) AS service_group,
    CAST("Merchant" AS VARCHAR) AS merchant
FROM {{ ref('merchant') }}