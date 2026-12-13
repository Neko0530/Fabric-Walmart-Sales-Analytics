# STEP 2 - BRONZE: load the file exactly as it is into a table
raw = spark.read.csv("Files/raw/Walmart.csv", header=True, inferSchema=True)
raw.write.mode("overwrite").saveAsTable("bronze_walmart_sales")

print("Rows loaded:", raw.count())
display(raw.limit(5))
