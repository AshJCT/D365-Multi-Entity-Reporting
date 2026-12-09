WITH visit_order AS (
    SELECT 
        ROW_NUMBER() OVER (
            PARTITION BY workorder 
            ORDER BY actualstarttime DESC, actualendtime
        ) AS visitorder,
        workorder,
        actualstarttime,
        actualendtime,
        cause,
        fault,
        engineer_notes
    FROM dsa.visit
    WHERE actualstarttime IS NOT NULL 
      AND cause IS NOT NULL
)
SELECT 
    workorder,
    actualstarttime,
    actualendtime,
    cause,
    fault,
    engineer_notes
FROM visit_order 
WHERE visitorder = 1;
