import pandas as pd
from InspectCSV import shows
from Cinema_Starter import capacity

# Question 1
cols = ["FilmID", "City", "Screen", "Slot", "Rating"]
for col in cols:
    shows[col] = shows[col].str.strip()
shows["City"] = shows["City"].str.title()
for col in ["FilmID", "Screen", "Slot", "Rating"]:
    shows[col] = shows[col].str.upper()

# Question 2
shows["Slot"] = shows["Slot"].replace({
    "AM": "MORNING",
    "PM": "AFTERNOON",
    "EVE": "EVENING"
})

# Question 3
shows["Rating"] = shows["Rating"].replace("", pd.NA)
shows["Rating"] = shows["Rating"].fillna("UNKNOWN")

# Question 4
print("Missing before conversion:")
print(shows[["Tickets", "Price"]].isna().sum())
shows["Tickets"] = pd.to_numeric(shows["Tickets"], errors="coerce")
shows["Price"] = pd.to_numeric(shows["Price"], errors="coerce")
shows["Date"] = pd.to_datetime(shows["Date"], errors="coerce")
print("Missing after conversion:")
print(shows[["Tickets", "Price"]].isna().sum())

# Step 1
shows = shows.dropna(subset=["FilmID", "Date", "Tickets", "Price"])
print("After Step 1:", len(shows))

# Step 2
shows["Tickets"] = shows["Tickets"].astype(int)
shows["Price"] = shows["Price"].astype(int)
print("After Step 2:", len(shows))

# Step 3
shows["Capacity"] = shows["Screen"].map(capacity)
print("After Step 3:", len(shows))

# Step 4
shows = shows[
    (shows["Tickets"] >= 0) &
    (shows["Tickets"] <= shows["Capacity"]) &
    (shows["Price"] > 0)
]
print("After Step 4:", len(shows))

# Step 5
clean = shows.reset_index(drop=True)
print("After Step 5:", len(clean))