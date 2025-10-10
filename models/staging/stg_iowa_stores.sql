WITH source AS (
    -- We select from the source table, but this time we don't use DISTINCT yet.
    SELECT
        store_number,
        store_name,
        address,
        city,
        zip_code,
        county_number,
        county,
        date -- We need the date to find the most recent record
    FROM
        {{ source('iowa_liquor_sales', 'sales') }}
    WHERE store_name IS NOT NULL
),

renamed AS (
    SELECT
        store_number,
        store_name,
        address,
        city,
        zip_code,
        county_number,
        county,
        -- We use a window function to assign a row number to each store, ordered by date.
        -- The most recent record for each store will get row_number = 1.
        ROW_NUMBER() OVER (PARTITION BY store_number ORDER BY date DESC) as rn
    FROM source
)

-- Finally, we select only the most recent record for each store.
SELECT
    store_number,
    store_name,
    address,
    city,
    zip_code,
    county_number,
    county
FROM renamed
WHERE rn = 1