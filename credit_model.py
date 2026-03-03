import pyodbc
import pandas as pd
from sklearn.model_selection import train_test_split
from sklearn.linear_model import LogisticRegression
from sklearn.metrics import accuracy_score, confusion_matrix

# 1. Connect to SQL
conn_str = (
    r'DRIVER={SQL Server};'
    r'SERVER=localhost\SQLEXPRESS;' # Check your server name!
    r'DATABASE=CreditRiskDB;'
    r'Trusted_Connection=yes;'
)
conn = pyodbc.connect(conn_str)
print("--- Connected to SQL ---")

# 2. Load Data
query = "SELECT * FROM vw_ModelData"
df = pd.read_sql(query, conn)
conn.close()

# 3. Pre-Processing
# We split the data into "Features" (X) and "Target" (y)
X = df[['Age', 'AnnualIncome', 'LoanAmount', 'CreditScore', 'DTI_Ratio']]
y = df['Target_Label']

# Split into Training (Teaching the model) and Testing (Grading the model)
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.3, random_state=42)

# 4. Train the Logistic Regression Model
print("--- Training Model ---")
model = LogisticRegression()
model.fit(X_train, y_train)

# 5. Evaluate
predictions = model.predict(X_test)
accuracy = accuracy_score(y_test, predictions)
print(f"Model Accuracy: {accuracy:.2f}")

# 6. The "Magic": Show the Importance of each Factor
# This tells us WHAT drives defaults (e.g., is it Credit Score or Income?)
importance = pd.DataFrame({
    'Feature': X.columns,
    'Importance': model.coef_[0]
})
print("\n--- What Drives Default? ---")
print(importance.sort_values(by='Importance', ascending=False))