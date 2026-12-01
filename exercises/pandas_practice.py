# Run free in browser: https://nerdit.in/playground
# Cheatsheet: https://nerdit.in/cheatsheet
import pandas as pd

df = pd.DataFrame({
    "city": ["Mumbai", "Pune", "Mumbai", "Delhi"],
    "course": ["SQL", "SQL", "Python", "Python"],
    "sales": [120, 90, 150, 110],
})
print(df.groupby("city")["sales"].agg(["count", "sum", "mean"]))
