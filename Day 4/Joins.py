
import pandas as pd
from Clean_And_Validate import clean
from Cinema_Starter import films

# Question 1 - Left join
left_join = clean.merge(
    films,
    on="FilmID",
    how="left",
    indicator=True
)
unknown_films = left_join[left_join["_merge"] == "left_only"]
print("Unknown film codes:")
print(unknown_films["FilmID"].unique())
print("Number of screenings for each unknown film:")
print(unknown_films["FilmID"].value_counts())


# Question 2 - Right join
right_join = clean.merge(
    films,
    on="FilmID",
    how="right",
    indicator=True
)
no_screenings = right_join[right_join["_merge"] == "right_only"]
print("Films without screenings:")
print(no_screenings["Title"])


# Question 3 - Outer join
outer_join = clean.merge(
    films,
    on="FilmID",
    how="outer",
    indicator=True
)
print("Outer join counts:")
print(outer_join["_merge"].value_counts())

# Question 4 - Inner join
report = clean.merge(
    films,
    on="FilmID",
    how="inner"
)
print("Matched screening records:")
print(report.head())
print("Report shape:")
print(report.shape)
