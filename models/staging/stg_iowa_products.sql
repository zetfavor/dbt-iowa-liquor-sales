WITH source AS (
    SELECT
        item_number,
        item_description,
        category,
        category_name,
        vendor_number,
        vendor_name,
        date -- We need the date to find the most recent record
    FROM
        {{ source('iowa_liquor_sales', 'sales') }}
    WHERE item_description IS NOT NULL
),

renamed AS (
    SELECT
        item_number,
        item_description,
        category,
        category_name,
        vendor_number,
        vendor_name,
        ROW_NUMBER() OVER (PARTITION BY item_number ORDER BY date DESC) as rn
    FROM source
)

SELECT
    item_number,
    item_description,
    category,
    category_name,
    vendor_number,
    vendor_name
FROM renamed
WHERE rn = 1