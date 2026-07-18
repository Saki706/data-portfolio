# Data & AI Analytics Portfolio | 数据与AI分析作品集

华南师范大学大数据管理与应用专业个人作品集，聚焦数据分析、BI、AI产品运营和商业策略。

> **Disclosure / 说明：** `projects/` 中新增的4个项目均为个人模拟项目，用于展示分析方法、代码能力和业务理解，不代表真实企业业务数据。

## Projects

| Project | Skills | Main output |
|---|---|---|
| [User Growth Funnel & Retention](projects/01-user-growth-funnel-retention) | SQL, SQLite, JOIN, CTE, retention | Funnel, D1/D7/D30 retention, WAU |
| [AI Content Evaluation & Prompt Optimization](projects/02-ai-content-evaluation-prompt-optimization) | AI evaluation, prompt analysis, pandas | Prompt comparison, failure tags |
| [Sportswear Business & Profit Analysis](projects/03-sportswear-business-profit-analysis) | SQL, pandas, e-commerce metrics | GMV, margin, ROAS, SKU quadrant |
| [Sales Data Quality Audit & ETL](projects/04-sales-data-quality-etl) | Python, pandas, ETL, data quality | Cleaning rules and audit report |

## Recommended learning order

1. `04-sales-data-quality-etl`：先理解数据为什么需要清洗。
2. `01-user-growth-funnel-retention`：掌握多表关联、漏斗和留存口径。
3. `03-sportswear-business-profit-analysis`：理解电商经营指标和商品策略。
4. `02-ai-content-evaluation-prompt-optimization`：把部分模拟样本替换成自己的真实AI输出。

## Local setup

```bash
python -m venv .venv
# Windows PowerShell
.venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

进入具体项目目录后运行对应Python文件。SQL项目可使用任意SQLite客户端打开 `.db` 文件，并执行 `.sql` 文件。

## Skills demonstrated

- Python: pandas, NumPy
- SQL: JOIN, CTE, CASE WHEN, window functions, cohort analysis
- BI & business analysis: GMV, CVR, return rate, gross margin, ROAS
- AI product operations: evaluation criteria, prompt version comparison, quality control

## Contact

Resume contact information is intentionally not stored in this public repository.
