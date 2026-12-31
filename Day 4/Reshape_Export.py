import pandas as pd
from Revenue_And_Performance_Analysis import report

# Question 1
pivot = pd.pivot_table(
    report,
    index="City",
    columns="Slot",
    values="Revenue",
    aggfunc="sum",
    fill_value=0
)
print("Pivot Table:")
print(pivot)
print("Pivot Shape:")
print(pivot.shape)

# Question 2
pivot_reset = pivot.reset_index()
melted = pd.melt(
    pivot_reset,
    id_vars=["City"],
    var_name="Slot",
    value_name="Revenue"
)
print("Melted Data:")
print(melted)
print("Melted Shape:")
print(melted.shape)

# Question 3
print("Report Revenue:")
print(report["Revenue"].sum())

print("Pivot Revenue:")
print(pivot.sum().sum())

print("Melted Revenue:")
print(melted["Revenue"].sum())

# Question 4
report.to_csv("MatchedShows.csv", index=False)
melted.to_csv("CitySlotRevenue.csv", index=False)