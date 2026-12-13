# STEP 1 - Download the Walmart sales file into the lakehouse "Files" folder
# (same data as the Kaggle "Walmart Sales" dataset: 45 stores, weekly sales 2010-2012)
import requests
import os

url = "https://raw.githubusercontent.com/samartho4/Walmart-sales-analysis/main/Walmart.csv"
os.makedirs("/lakehouse/default/Files/raw", exist_ok=True)
open("/lakehouse/default/Files/raw/Walmart.csv", "wb").write(requests.get(url).content)

print("Walmart.csv is in Files/raw")
