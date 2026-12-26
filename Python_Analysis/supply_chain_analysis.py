# Supply Chain Analysis Project

# Import required libraries
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns

print("All libraries imported successfully!")
# Load the dataset
#df = pd.read_excel("Supply_Chain_Analysis.xlsx", sheet_name="Supply_Chain_Dataset")
#df = pd.read_excel("Python_Analysis/Supply_Chain_Analysis.xlsx", sheet_name="Supply_Chain_Dataset")
df = pd.read_excel(
    "Python_Analysis/Supply_Chain_Analysis.xlsx",
    sheet_name="Supply_Chain_Dataset",
    usecols="A:P"
)
# Display dataset information
print("\nDataset loaded successfully!")
print("Dataset Shape:", df.shape)

print("\nFirst 5 Records:")
print(df.head())
print("Python analysis script completed!")
print("\nAll Column Names:")
print(df.columns.tolist())

print("\nTotal Columns:", len(df.columns))
print("\nMissing Values in Each Column:")
print(df.isnull().sum())

print("\nTotal Missing Values:")
print(df.isnull().sum().sum())
# Check duplicate records
print("\nDuplicate Records:")
print(df.duplicated().sum())
# Check data types
print("\nColumn Data Types:")
print(df.dtypes)
# Descriptive statistical analysis
print("\nDescriptive Statistics:")
print(df.describe())
# Region-wise record analysis
print("\nRegion-wise Record Count:")
print(df["Region"].value_counts())
# Warehouse-wise record analysis
print("\nWarehouse-wise Record Count:")
print(df["Warehouse_ID"].value_counts().sort_index())
# Region-wise Revenue Analysis
print("\nRegion-wise Total Revenue:")
print(df.groupby("Region")["Revenue"].sum().sort_values(ascending=False))
# Warehouse-wise Revenue Analysis
print("\nWarehouse-wise Total Revenue:")
print(df.groupby("Warehouse_ID")["Revenue"].sum().sort_values(ascending=False))
# Supplier-wise Revenue Analysis
print("\nSupplier-wise Total Revenue:")
print(df.groupby("Supplier_ID")["Revenue"].sum().sort_values(ascending=False))
# Supplier-wise Average Lead Time Analysis
print("\nSupplier-wise Average Lead Time:")
print(df.groupby("Supplier_ID")["Supplier_Lead_Time_Days"].mean().round(2).sort_values(ascending=False))
# Promotion-wise Revenue Analysis
print("\nPromotion-wise Revenue Analysis:")
print(df.groupby("Promotion_Flag")["Revenue"].agg(["sum", "mean", "count"]).round(2))
# Stockout Analysis
print("\nStockout Analysis:")
print(df["Stockout_Flag"].value_counts())# Warehouse-wise Average Inventory Analysis
print("\nWarehouse-wise Average Inventory Level:")
print(df.groupby("Warehouse_ID")["Inventory_Level"].mean().round(2))
# Region-wise Demand Forecast Analysis
print("\nRegion-wise Average Demand Forecast:")
print(df.groupby("Region")["Demand_Forecast"].mean().round(2))
# Region-wise Demand Forecast Analysis
print("\nRegion-wise Average Demand Forecast:")
print(df.groupby("Region")["Demand_Forecast"].mean().round(2))
# Top 10 SKUs by Revenue
print("\nTop 10 SKUs by Revenue:")
print(
    df.groupby("SKU_ID")["Revenue"]
    .sum()
    .sort_values(ascending=False)
    .head(10)
)
# Low Inventory Analysis
print("\nLow Inventory Analysis:")
low_inventory = df[df["Inventory_Level"] < df["Reorder_Point"]]

print("Total Low Inventory Records:", len(low_inventory))
print("\nWarehouse-wise Low Inventory Records:")
print(low_inventory["Warehouse_ID"].value_counts().sort_index())
# Monthly Revenue Analysis
print("\nMonthly Revenue Analysis:")

df["Month"] = df["Date"].dt.month

monthly_revenue = df.groupby("Month")["Revenue"].sum()

print(monthly_revenue.round(2))

# Monthly Units Sold Analysis
print("\nMonthly Units Sold Analysis:")

print(
    df.groupby("Month")["Units_Sold"]
    .sum()
)
# Overall Business Performance Analysis

print("\nOverall Business Performance Analysis:")

print("Total Units Sold:", df["Units_Sold"].sum())

print("Total Revenue:", round(df["Revenue"].sum(), 2))

print("Average Revenue:", round(df["Revenue"].mean(), 2))

print("Average Unit Cost:", round(df["Unit_Cost"].mean(), 2))

print("Average Unit Price:", round(df["Unit_Price"].mean(), 2))

print("Average Inventory Level:", round(df["Inventory_Level"].mean(), 2))

print("Average Supplier Lead Time:",
      round(df["Supplier_Lead_Time_Days"].mean(), 2))
      # Export Cleaned Dataset
df.to_csv(
    "Python_Analysis/Supply_Chain_Analysis_Output.csv",
    index=False
)

print("\nPython analysis dataset exported successfully!")
# Monthly Revenue Trend Chart

monthly_revenue = df.groupby(df["Date"].dt.month)["Revenue"].sum()

plt.figure(figsize=(10, 5))
plt.plot(monthly_revenue.index, monthly_revenue.values, marker="o")

plt.title("Monthly Revenue Trend")
plt.xlabel("Month")
plt.ylabel("Total Revenue")
plt.xticks(range(1, 13))
plt.grid(True)

plt.savefig("Python_Analysis/Monthly_Revenue_Trend.png")
plt.show()

print("Monthly Revenue Chart created successfully!")
# Region-wise Revenue Bar Chart

region_revenue = df.groupby("Region")["Revenue"].sum().sort_values(ascending=False)

plt.figure(figsize=(9, 5))
region_revenue.plot(kind="bar")

plt.title("Region-wise Total Revenue")
plt.xlabel("Region")
plt.ylabel("Total Revenue")
plt.xticks(rotation=0)
plt.grid(axis="y")

plt.savefig("Python_Analysis/Region_Wise_Revenue.png")
plt.show()

print("Region-wise Revenue Chart created successfully!")
# Warehouse-wise Revenue Bar Chart

warehouse_revenue = df.groupby("Warehouse_ID")["Revenue"].sum().sort_values(ascending=False)

plt.figure(figsize=(9, 5))
warehouse_revenue.plot(kind="bar")

plt.title("Warehouse-wise Total Revenue")
plt.xlabel("Warehouse")
plt.ylabel("Total Revenue")
plt.xticks(rotation=0)
plt.grid(axis="y")

plt.savefig("Python_Analysis/Warehouse_Wise_Revenue.png")
plt.show()

print("Warehouse-wise Revenue Chart created successfully!")
# Supplier-wise Revenue Bar Chart

supplier_revenue = df.groupby("Supplier_ID")["Revenue"].sum().sort_values(ascending=False)

plt.figure(figsize=(10, 5))
supplier_revenue.plot(kind="bar")

plt.title("Supplier-wise Total Revenue")
plt.xlabel("Supplier")
plt.ylabel("Total Revenue")
plt.xticks(rotation=45)
plt.grid(axis="y")

plt.tight_layout()
plt.savefig("Python_Analysis/Supplier_Wise_Revenue.png")
plt.show()

print("Supplier-wise Revenue Chart created successfully!")
# Average Inventory Level by Warehouse Chart

warehouse_inventory = df.groupby("Warehouse_ID")["Inventory_Level"].mean()

plt.figure(figsize=(9, 5))
warehouse_inventory.plot(kind="bar")

plt.title("Average Inventory Level by Warehouse")
plt.xlabel("Warehouse")
plt.ylabel("Average Inventory Level")
plt.xticks(rotation=0)
plt.grid(axis="y")

plt.tight_layout()
plt.savefig("Python_Analysis/Warehouse_Inventory_Analysis.png")
plt.show()

print("Warehouse Inventory Chart created successfully!")
# Promotion Impact on Average Revenue Chart

promotion_revenue = df.groupby("Promotion_Flag")["Revenue"].mean()

plt.figure(figsize=(8, 5))
promotion_revenue.plot(kind="bar")

plt.title("Promotion Impact on Average Revenue")
plt.xlabel("Promotion (0 = No, 1 = Yes)")
plt.ylabel("Average Revenue")
plt.xticks(rotation=0)
plt.grid(axis="y")

plt.tight_layout()
plt.savefig("Python_Analysis/Promotion_Impact_on_Revenue.png")
plt.show()

print("Promotion Impact Chart created successfully!")
# Supplier-wise Average Lead Time Chart

supplier_lead_time = df.groupby("Supplier_ID")["Supplier_Lead_Time_Days"].mean().sort_values(ascending=False)

plt.figure(figsize=(10, 5))
supplier_lead_time.plot(kind="bar")

plt.title("Average Supplier Lead Time")
plt.xlabel("Supplier")
plt.ylabel("Average Lead Time (Days)")
plt.xticks(rotation=45)
plt.grid(axis="y")

plt.tight_layout()
plt.savefig("Python_Analysis/Supplier_Lead_Time_Analysis.png")
plt.show()

print("Supplier Lead Time Chart created successfully!")
# Region-wise Demand Forecast Chart

region_demand = df.groupby("Region")["Demand_Forecast"].mean()

plt.figure(figsize=(9, 5))
region_demand.plot(kind="bar")

plt.title("Average Demand Forecast by Region")
plt.xlabel("Region")
plt.ylabel("Average Demand Forecast")
plt.xticks(rotation=0)
plt.grid(axis="y")

plt.tight_layout()
plt.savefig("Python_Analysis/Region_Demand_Forecast.png")
plt.show()

print("Demand Forecast Chart created successfully!")