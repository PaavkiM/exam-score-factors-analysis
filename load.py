import sqlite3
import pandas as pd

data = pd.read_csv("original_students.csv")
conn = sqlite3.connect("exam.db")
data.to_sql("original_students", conn, if_exists="replace", index=False)
conn.close()
print("Done:", len(data), "rows loaded")