


select
tx.HASH_KEY,
tx.BLOCK_TIMESTAMP,
tx.BLOCK_NUMBER,
tx.IS_COINBASE,
f.value:address::string as output_address,
f.value:value::float as output_value

from {{ ref("stg_btc")}} tx,

lateral FLATTEN (input => outputs) f

WHERE f.value:address is not null