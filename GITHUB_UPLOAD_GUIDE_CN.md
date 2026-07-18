# GitHub首次上传与项目理解指南

## 一、先理解再上传

每个项目按以下顺序阅读：
1. `README.md`：看项目目标、技能和运行方法。
2. `README_CN.md`：看中文详细说明和面试问题。
3. 原始CSV：理解每一列代表什么。
4. Python/SQL代码：从输入、处理、输出三个部分阅读。
5. 结果CSV与PNG：核对代码输出是否与README一致。
6. 自己修改一个参数并重新运行，确认项目不是“只会展示”。

## 二、首次运行建议

先安装 Python 3 和 VS Code。在本文件夹打开终端：

```bash
python -m venv .venv
.venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

然后依次运行：

```bash
cd projects/04-sales-data-quality-etl
python etl_cleaning.py

cd ../01-user-growth-funnel-retention
python build_project.py

cd ../03-sportswear-business-profit-analysis
python analyze_business.py

cd ../02-ai-content-evaluation-prompt-optimization
python analyze_evaluation.py
```

## 三、GitHub网页上传

1. 注册并登录 GitHub。
2. 右上角 `+` → `New repository`。
3. Repository name：`data-ai-analytics-portfolio`。
4. Description：`Data analysis, BI, AI product operations and business analytics portfolio.`
5. 选择 `Public`。
6. 不勾选额外创建README、.gitignore或License，因为本文件夹已经包含。
7. 创建仓库后，选择上传现有文件。
8. 把本文件夹解压后，拖入其中所有内容；不要只上传ZIP。
9. Commit message填写：`Initial portfolio upload`。
10. 提交后检查首页是否自动显示README和4个项目链接。

## 四、上传后必须检查

- 每个项目页面能看到说明。
- PNG图片能预览。
- CSV可以打开。
- Python和SQL文件显示正常。
- README明确说明项目为个人模拟项目。
- 仓库里没有手机号、邮箱、身份证、公司内部数据、API Key或密码。

## 五、简历中怎么放

可在简历联系方式附近写：
`GitHub: github.com/你的用户名/data-ai-analytics-portfolio`

不要写“企业实战项目”，应写“个人模拟项目”或“个人分析项目”。
