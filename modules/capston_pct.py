import pandas as pd
import numpy as np
import pandas as pd

# Number of teams you want to create (adjust as needed)
num_teams = 10

# Create the columns
columns = [
    "Team Number",
    "Member 1 Name", "Member 1 Adm No", "Member 1 Email",
    "Member 2 Name", "Member 2 Adm No", "Member 2 Email",
    "Member 3 Name", "Member 3 Adm No", "Member 3 Email",
    "Member 4 Name", "Member 4 Adm No", "Member 4 Email",

    "Project Idea (optional)"
]

# Create empty data for the teams
data = []
for i in range(1, num_teams + 1):
    data.append([i] + [""] * (len(columns) - 1))

# Create DataFrame
df = pd.DataFrame(data, columns=columns)

# Save to Excel
df.to_excel("Team_Formation_Template.xlsx", index=False)

print("Excel template created successfully!")
import pandas as pd

df = pd.read_excel("Team_Formation_Template.xlsx")
print(df)

