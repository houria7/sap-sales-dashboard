#!/usr/bin/env python
# coding: utf-8

# In[1]:


import pandas as pd

# table: (columns to keep, key that identifies one record)
tables = {
    "vbak": (["vbeln", "erdat", "auart", "vkorg", "vtweg", "kunnr", "netwr", "waerk"], ["vbeln"]),
    "vbap": (["vbeln", "posnr", "matnr", "kwmeng", "vrkme", "netwr", "waerk"], ["vbeln", "posnr"]),
    "kna1": (["kunnr", "name1", "land1", "ort01", "regio"], ["kunnr"]),
    "mara": (["matnr", "mtart", "matkl", "meins"], ["matnr"]),
    "makt": (["matnr", "spras", "maktx"], ["matnr"]),
}
extra = ["mandt", "recordstamp", "operation_flag"]

for name, (cols, key) in tables.items():
    df = pd.read_csv(f"{name}.csv", dtype=str,
                     usecols=lambda c: c.lower() in cols + extra)
    df.columns = df.columns.str.lower()
    before = len(df)

    missing = [c for c in cols if c not in df.columns]
    if missing:
        print(name, "missing columns:", missing)

    if name == "makt":
        df = df[df["spras"].isin(["E", "EN"])]
    if "mandt" in df.columns:
        key = ["mandt"] + key
    if "recordstamp" in df.columns:
        df = df.sort_values("recordstamp")
    df = df.drop_duplicates(subset=key, keep="last")
    if "operation_flag" in df.columns:
        df = df[df["operation_flag"] != "D"]

    df.to_csv(f"{name}_clean.csv", index=False)
    print(name, before, "->", len(df))


# In[2]:


import pandas as pd

t = {n: pd.read_csv(f"{n}_clean.csv", dtype=str) for n in ["vbak", "vbap", "kna1", "mara"]}

for child, parent, col in [("vbap", "vbak", "vbeln"), ("vbak", "kna1", "kunnr"), ("vbap", "mara", "matnr")]:
    missing = (~t[child][col].isin(t[parent][col])).sum()
    print(f"{child} rows with no match in {parent}: {missing}")


# In[ ]:




