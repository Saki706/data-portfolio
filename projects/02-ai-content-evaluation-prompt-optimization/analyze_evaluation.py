import pandas as pd

df=pd.read_csv("ai_content_evaluation_samples.csv")
metrics=["relevance","product_consistency","structure","naturalness","compliance"]
weights={"relevance":0.25,"product_consistency":0.25,"structure":0.15,"naturalness":0.15,"compliance":0.20}
df["weighted_score"]=sum(df[k]*w for k,w in weights.items())
df["pass_flag"]=(df["weighted_score"]>=3.6)&(df[["relevance","product_consistency","compliance"]].min(axis=1)>=3.0)
print(df.groupby("prompt_version").agg(avg_score=("weighted_score","mean"),pass_rate=("pass_flag","mean"),score_std=("weighted_score","std")))
print("\nFailure tags:")
print(df[df.failure_tag!="无明显问题"].groupby(["prompt_version","failure_tag"]).size())
