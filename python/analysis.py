from pathlib import Path
import pandas as pd
import matplotlib.pyplot as plt

DATA = Path(__file__).resolve().parents[1] / "data" / "hr_employee_data.csv"
OUT = Path(__file__).resolve().parents[1] / "output"
OUT.mkdir(exist_ok=True)

df = pd.read_csv(DATA)
df["AttritionFlag"] = (df["Attrition"] == "Yes").astype(int)

print("Rows, columns:", df.shape)
print("\nMissing values:\n", df.isna().sum())
print("\nOverall attrition rate (%):", round(df["AttritionFlag"].mean()*100, 2))
print("\nAttrition by department (%):\n",
      (df.groupby("Department")["AttritionFlag"].mean()*100).round(2).sort_values(ascending=False))
print("\nAttrition by overtime (%):\n",
      (df.groupby("OverTime")["AttritionFlag"].mean()*100).round(2))
print("\nAverage income by attrition:\n", df.groupby("Attrition")["MonthlyIncome"].mean().round(0))

# Save department attrition summary
summary = df.groupby("Department").agg(
    Employees=("EmployeeID", "count"),
    EmployeesLeft=("AttritionFlag", "sum"),
    AttritionRate=("AttritionFlag", "mean")
).reset_index()
summary["AttritionRate"] = (summary["AttritionRate"]*100).round(2)
summary.to_csv(OUT/"department_attrition_summary.csv", index=False)

# Chart
summary.sort_values("AttritionRate").plot(
    x="Department", y="AttritionRate", kind="barh", legend=False,
    title="Attrition Rate by Department", xlabel="Attrition rate (%)"
)
plt.tight_layout()
plt.savefig(OUT/"attrition_by_department.png", dpi=160)
print("\nOutputs saved in:", OUT)
