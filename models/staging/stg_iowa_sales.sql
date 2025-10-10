SELECT
    -- Primary key
    invoice_and_item_number,
    
    -- Foreign keys
    store_number,
    item_number,

    -- Transaction info
    date,
    pack,
    bottle_volume_ml,
    state_bottle_cost,
    state_bottle_retail,
    bottles_sold,
    sale_dollars,
    volume_sold_liters,
    volume_sold_gallons
FROM
    {{ source('iowa_liquor_sales', 'sales') }}
/* WHERE
    -- Filter for a single day for development
    date = '2021-06-03' */