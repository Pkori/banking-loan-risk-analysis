
import pandas as pd
import matplotlib.pyplot as plt

df = pd.read_csv('../Dataset/banking_loan_risk_dataset.csv')

# Default Rate
default_rate = (df['Default_Status'] == 'Yes').mean() * 100
print("Default Rate:", round(default_rate, 2), "%")

# Average Credit Score by Loan Status
print(df.groupby('Loan_Status')['Credit_Score'].mean())

# Simple Visualization
df.groupby('Loan_Status')['Credit_Score'].mean().plot(kind='bar')
plt.title("Average Credit Score by Loan Status")
plt.xlabel("Loan Status")
plt.ylabel("Credit Score")
plt.show()
