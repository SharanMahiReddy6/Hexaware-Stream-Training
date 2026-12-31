import pandas as pd
from Cinema_Starter import jan, columns

types = {name: "string" for name in columns}
types["ShowID"] = "int32"
raw = pd.read_csv(
    "Screenings.csv",
    dtype=types,
    na_values=["?", "-"]
)
print(raw.shape)

# Question 1
print(raw.head())
print(raw.tail())
raw.info()
print(raw.dtypes)

# Question 2
print(raw.isna().sum())

# Question 3
print(raw["Screen"].unique())
print(raw["Slot"].unique())
print(raw["Rating"].unique())

# Question 4
duplicates = raw[raw.duplicated(keep=False)]
print(duplicates)
raw = raw.drop_duplicates()
print(raw.shape)

# Question 5
shows = pd.concat([jan, raw],ignore_index=True)
print(shows.shape)
print("Unique ShowID:", shows["ShowID"].nunique())
print("Total ShowID:", len(shows))