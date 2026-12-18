import pandas

def model(dbt,session):

    dbt.config(materialized="table",packages=["pandas"])

    df = dbt.ref("stg_btc").to_pandas()

    df["outputs"] = df["outputs"].apply(simplejson.loads)

    df_exploded = df.explode ("outputs").reset_index(drop = True)

    df_outputs = pandas.json_normalize(df_exploded.drop(columns = "outputs"))[["address","value"]]

    df_final = pandas.concat([df_exploded.drop(columns="outputs"),df_outputs],axis=1)

    df_final = df_final[df_final["address"].notnull()]

    df_final.columns = [col.upper() for col in df_final.columns]

    return df_final