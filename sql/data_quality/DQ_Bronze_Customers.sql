SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT customer_id) AS unique_customers,

    COUNT(customer_id) -
        COUNT(DISTINCT customer_id) AS duplicate_ids,

    SUM(CASE
        WHEN NULLIF(TRIM(customer_id), '') IS NULL
        THEN 1 ELSE 0
    END) AS missing_customer_ids,

    SUM(CASE
        WHEN NULLIF(TRIM(customer_name), '') IS NULL
        THEN 1 ELSE 0
    END) AS missing_customer_names,

    SUM(CASE
        WHEN NULLIF(TRIM(region), '') IS NULL
        THEN 1 ELSE 0
    END) AS missing_regions,

    SUM(CASE
        WHEN NULLIF(TRIM(registration_date), '') IS NULL
        OR TRY_CAST(registration_date AS DATE) IS NULL
        THEN 1 ELSE 0
    END) AS invalid_or_missing_dates

FROM dbo.raw_customers;