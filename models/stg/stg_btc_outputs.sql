
{{

config (
    materialized = 'incremental',
    incremental_strategy = 'append',
    )

}}

WITH flatten_outputs AS (

SELECT
tx.HASH_KEY,
tx.BLOCK_TIMESTAMP,
tx.BLOCK_NUMBER,
tx.IS_COINBASE,
f.value:address::string AS output_address,
f.value:value::float AS output_value

FROM {{ ref("stg_btc")}} tx,

lateral FLATTEN (input => outputs) f

WHERE f.value:address IS NOT NULL


{% if is_incremental() %}

AND tx.BLOCK_TIMESTAMP >= (SELECT MAX(BLOCK_TIMESTAMP) FROM {{ this }} )

{% endif %}

)


SELECT
    HASH_KEY,
    BLOCK_TIMESTAMP,
    BLOCK_NUMBER,
    IS_COINBASE,
    output_address,
    output_value

FROM flatten_outputs
    
