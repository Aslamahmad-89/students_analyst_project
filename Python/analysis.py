import pandas as pd

df = pd.read_csv("StudentPerformanceFactors.csv")

# Missing values ko "Unknown" se bhrna
df['Teacher_Quality'] = df['Teacher_Quality'].fillna('Unknown')
df['Parental_Education_Level'] = df['Parental_Education_Level'].fillna('Unknown')
df['Distance_from_Home'] = df['Distance_from_Home'].fillna('Unknown')


print(df.info())


numeric_df = df.select_dtypes(include='number')
correlation = numeric_df.corr()
print(correlation)

import matplotlib.pyplot as plt
import seaborn as sns

plt.figure(figsize=(10, 8))
sns.heatmap(correlation, annot=True, cmap='coolwarm', fmt='.2f')
plt.title('Correlation Heatmap - Student Performance Factors')
plt.tight_layout()
plt.savefig('correlation_heatmap.png')
plt.show()

# Pass/Fail column banana (70+ = Pass, threshold average ke aas-paas rakha hai)
df['Result'] = df['Exam_Score'].apply(lambda x: 'Pass' if x >= 70 else 'Fail')

# Kitne Pass aur kitne Fail hain, count karna
print(df['Result'].value_counts())

plt.figure(figsize=(8, 6))
sns.boxplot(x='Result', y='Attendance', data=df)
plt.title('Attendance Distribution: Pass vs Fail')
plt.savefig('attendance_boxplot.png')
plt.show()

plt.figure(figsize=(8, 6))
sns.scatterplot(x='Hours_Studied', y='Exam_Score', data=df)
plt.title('Hours Studied vs Exam Score')
plt.savefig('scatter_hours_score.png')
plt.show()