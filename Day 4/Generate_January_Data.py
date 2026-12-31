import pandas as pd
from Cinema_Starter import films, jan, capacity

# Question 1
print(films.shape)
print(jan.shape)
print(capacity.loc["C"])
print(jan.iloc[-5:])

# Question 2
comedies = films[
    (films["Genre"] == "Comedy") &
    (films["Minutes"] < 100)
]
comedies = comedies.sort_values("Minutes")
print(comedies.head(10))

# Question 3
films["Length"] = films["Minutes"].apply(
    lambda x: "Long" if x >= 120 else "Standard"
)
print(films.head())