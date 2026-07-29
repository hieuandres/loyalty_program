

WITH dates AS (

    SELECT
        generate_series(
            DATE '2021-01-01',
            DATE '2022-12-31',
            INTERVAL '1 day'
        )::date AS date_key

)

SELECT

    date_key,

    EXTRACT(YEAR FROM date_key)::int AS year,

    EXTRACT(QUARTER FROM date_key)::int AS quarter,

    EXTRACT(MONTH FROM date_key)::int AS month,

    TO_CHAR(date_key, 'Month') AS month_name,

    EXTRACT(WEEK FROM date_key)::int AS week,

    EXTRACT(DAY FROM date_key)::int AS day,

    EXTRACT(DOW FROM date_key)::int AS day_of_week,

    TO_CHAR(date_key, 'Day') AS day_name,

    CASE
        WHEN EXTRACT(DOW FROM date_key) IN (0, 6) THEN TRUE
        ELSE FALSE
    END AS is_weekend,

    date_trunc('week', date_key)::date AS week_start_date,

    (date_trunc('week', date_key) + INTERVAL '6 day')::date AS week_end_date,

    to_char(date_trunc('week', date_key), 'DD/MM')
    || ' - ' ||
    to_char(date_trunc('week', date_key) + INTERVAL '6 day', 'DD/MM')
    AS week_range,

    CONCAT(
    TO_CHAR(date_key, 'IYYY'),
    '-W',
    TO_CHAR(date_key, 'IW'),
    ' (',
    TO_CHAR(date_trunc('week', date_key), 'DD/MM'),
    ' - ',
    TO_CHAR(date_trunc('week', date_key) + INTERVAL '6 day', 'DD/MM'),
    ')'
) AS week_range_year

FROM dates
ORDER BY date_key