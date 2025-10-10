{{
  config(
    materialized='incremental',
    unique_key='invoice_and_item_number'
  )
}}

WITH sales AS (
    SELECT * FROM {{ ref('stg_iowa_sales') }}
),

stores AS (
    SELECT * FROM {{ ref('stg_iowa_stores') }}
),

products AS (
    SELECT * FROM {{ ref('stg_iowa_products') }}
)

SELECT
    s.invoice_and_item_number,
    s.date,
    s.bottles_sold,
    s.sale_dollars,
    s.volume_sold_liters,
    s.store_number,
    s.item_number,
    st.store_name,
    st.city,
    st.county,
    p.item_description,
    p.category_name,
    p.vendor_name
FROM sales s
LEFT JOIN stores st ON s.store_number = st.store_number
LEFT JOIN products p ON s.item_number = p.item_number

-- This is the incremental logic
{% if is_incremental() %}
  WHERE s.date > (SELECT max(date) FROM {{ this }})
{% endif %}