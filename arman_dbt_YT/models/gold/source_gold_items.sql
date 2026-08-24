With dedup_key(
    SELECT
        *,
        ROW_NUMBER() OVER (PARTITION BY id ORDER BY updated_at DESC) AS row_num
    FROM {{ source('source', 'items') }}
)
SELECT
    id, name, category, updated_at
FROM dedup_key
WHERE row_num = 1