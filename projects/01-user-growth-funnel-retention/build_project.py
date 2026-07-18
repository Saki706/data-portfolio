import sqlite3
import pandas as pd

users=pd.read_csv("users.csv")
events=pd.read_csv("events.csv")
conn=sqlite3.connect("growth_analytics_rebuilt.db")
users.to_sql("users",conn,index=False,if_exists="replace")
events.to_sql("events",conn,index=False,if_exists="replace")
conn.execute("CREATE INDEX IF NOT EXISTS idx_events_user_time ON events(user_id,event_time)")
conn.commit()
for sql_file in ["01_channel_funnel.sql","02_cohort_retention.sql","03_weekly_active_users.sql"]:
    sql=open(sql_file,encoding="utf-8").read()
    result=pd.read_sql_query(sql,conn)
    result.to_csv(sql_file.replace(".sql","_rebuilt_result.csv"),index=False,encoding="utf-8-sig")
    print("\n",sql_file,"\n",result.head())
conn.close()
