import pandas as pd
df=pd.read_csv('C:/Users/vivek/OneDrive/Desktop/healhth_care/data/raw/healthcare_analytics_patient_flow_data.csv')
cleaned_df = df.copy()
cleaned_df.columns = (cleaned_df.columns.str.strip().str.lower().str.replace(" ", "_"))
cleaned_df["patient_admission_date"] = pd.to_datetime(cleaned_df["patient_admission_date"],format="%d/%m/%Y",errors="coerce")
cleaned_df['admission_year']=cleaned_df["patient_admission_date"].dt.year
cleaned_df["admission_month"]=cleaned_df["patient_admission_date"].dt.month
cleaned_df["admission_month_name"]=cleaned_df["patient_admission_date"].dt.month_name()
cleaned_df["admission_day_name"]=cleaned_df["patient_admission_date"].dt.day_name()
admission_time_dt = pd.to_datetime(cleaned_df["patient_admission_time"].astype(str).str.strip(),format="%I:%M:%S %p",errors="coerce")
cleaned_df["admission_hour"] = admission_time_dt.dt.hour.astype("Int64")
cleaned_df['department_referral']=cleaned_df["department_referral"].fillna("No Referral")
print(cleaned_df.columns)
print(cleaned_df.dtypes)
print(cleaned_df.isnull().sum())
print(cleaned_df["patient_satisfaction_score"].describe())
cleaned_df["patient_gender"]=(cleaned_df["patient_gender"].str.strip())
cleaned_df["patient_race"]=(cleaned_df["patient_race"].str.strip())
cleaned_df["patient_admission_flag"] = (cleaned_df["patient_admission_flag"].str.strip())
bins = [-1, 15, 30, 60, float("inf")]
labels = ["Short","Moderate","Long","Very Long"]
cleaned_df["wait_time_category"]=pd.cut(cleaned_df["patient_waittime"],bins=bins,labels=labels)
bins = [0, 17, 30, 50, 65, 120]
labels=["0-17","18-30","31-50","51-65","65+"]
cleaned_df["age_group"] = pd.cut(cleaned_df["patient_age"],bins=bins,labels=labels,include_lowest=True)
cleaned_df.to_csv('C:/Users/vivek/OneDrive/Desktop/healhth_care/data/cleaned/healthcare_cleaned.csv',index=False)