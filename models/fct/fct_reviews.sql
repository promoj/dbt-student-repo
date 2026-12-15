{{
    config(
        materialized = 'incremental',
        on_schema_change = 'fail'
    )
}}

WITH src_reviews AS (
    SELECT * FROM {{ ref('src_reviews') }}
)

SELECT *
FROM src_reviews AS src
WHERE src.review_text IS NOT NULL

{% if is_incremental() %}

AND src.review_date > (
    SELECT MAX(dest.review_date)
    FROM {{ this }} AS dest
)

{% endif %}