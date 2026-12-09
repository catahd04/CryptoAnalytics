
WITH WHALES AS (
    SELECT 

        output_address,
        sum(output_value) AS total_sent,
        count(*) AS tx_count
    FROM {{ ref ('stg_btc_transactions') }}
    WHERE output_value > 10
    GROUP BY  output_address

)

SELECT 
    w.output_address,
    w.total_sent,
    w.tx_count,
    {{convert_usd(' w.total_sent')}} AS total_sent_usd
FROM WHALES w
