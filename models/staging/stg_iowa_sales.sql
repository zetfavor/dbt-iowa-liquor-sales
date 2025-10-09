SELECT
    pack,
    bottle_volume_ml,
    state_bottle_cost,
    state_bottle_retail,
    bottles_sold,
    sale_dollars,
    volume_sold_liters,
    volume_sold_gallons,
    store_number,
    item_number
FROM
    {{ source('iowa_liquor_sales', 'sales') }}
WHERE
    -- Filter for a single day for development
    date = '2021-06-02'