import pandas as pd
from Joins import report

# Question 1
report["Revenue"] = report["Tickets"] * report["Price"]
report["OccupancyPct"] = (report["Tickets"] / report["Capacity"]) * 100

# Question 2
hyderabad = report[
    (report["City"] == "Hyderabad") &
    (report["Slot"] == "EVENING") &
    (report["OccupancyPct"] >= 90)
]
top10 = hyderabad.sort_values("Revenue", ascending=False).head(10)
print("Top 10 Highest Earning Screenings:")
print(top10[["Date", "Title", "Revenue"]])

# Question 3
film_summary = report.groupby(["FilmID", "Title"]).agg(
    Shows=("ShowID", "count"),
    TotalTickets=("Tickets", "sum"),
    TotalRevenue=("Revenue", "sum")
)
print("Top 5 Films by Revenue:")
print(film_summary.sort_values("TotalRevenue", ascending=False).head(5))

# Question 4
city_genre = report.groupby(["City", "Genre"]).agg(
    TotalRevenue=("Revenue", "sum"),
    AverageOccupancy=("OccupancyPct", "mean")
)

city_genre["AverageOccupancy"] = (city_genre["AverageOccupancy"].round(2))
print(city_genre)

# Question 5
report["CityRevenue"] = report.groupby("City")["Revenue"].transform("sum")
print(report[["City", "Revenue", "CityRevenue"]].head())
print("Original number of rows:", len(report))

# Question 6
slot_summary = report.groupby("Slot").agg(
    TotalTickets=("Tickets", "sum"),
    TotalRevenue=("Revenue", "sum")
)

slot_summary = slot_summary.sort_values("TotalTickets", ascending=False)

print("Slot Performance:")
print(slot_summary)

print("Busiest Slot:")
print(slot_summary["TotalTickets"].idxmax())

print("Highest Revenue Slot:")
print(slot_summary["TotalRevenue"].idxmax())