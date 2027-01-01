# SalesLens

A website that turns sales records into clear answers: the best months, the best products, the customers who may leave, and what may sell next.

**Live website:** https://saleslens-flax.vercel.app

![SalesLens shows each month of sales as a building](docs/website.png)

## What it does

- Shows every month of sales as a building. A taller building means more sales.
- Answers questions such as "Which product sells best?"
- Explains why sales went up or down.
- Groups customers and shows who may leave soon.
- Predicts the next 6 months.
- Works in 7 languages.
- Reads a shop's own CSV or Excel file. The file stays on the user's device.

## The data

Online Retail II is a public dataset of real orders from a UK gift shop, from December 2009 to December 2011. It is not stored here because the file is large. Download it from the [UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/502/online+retail+ii). The data is shared under the CC BY 4.0 licence.

| Step | Rows |
| --- | --- |
| Raw data | 1,067,371 |
| After removing repeated rows, cancelled orders, and rows with no quantity or price | 1,007,913 |
| After removing sales that were cancelled later, and rows that are not products | 996,825 |

## What the data shows

- Total sales were £19.1 million. Sales from January to November 2011 were 2.6% higher than in the same months of 2010.
- November 2011 was the best month and February 2011 was the weakest full month.
- The top 20% of customers brought in 76.7% of sales from known customers.
- 749 good customers had not bought for more than 90 days.
- In the Netherlands, one customer made 95.8% of sales.

## The prediction

Three simple ways were tested on 9 past months:

| Way | Average error |
| --- | --- |
| Same as last month | 18.2% |
| **Same month of last year** | **10.1%** |
| Same month of last year, with growth added | 10.2% |

The same month of last year had the smallest error, so SalesLens uses it. The data covers only two years, so the prediction is a guide and not a promise.

## Files

| File | What is inside |
| --- | --- |
| `index.html` | The website |
| `notebooks/01_analysis.ipynb` | Cleaning, products, seasons, customer groups and prediction in Python |
| `notebooks/02_sql.ipynb` | The database and the SQL analysis, with results |
| `sql/queries.sql` | The same SQL questions in one file |

## Made with

Python, pandas, NumPy, Matplotlib, SQL (SQLite), HTML, CSS and JavaScript

## Run the notebooks

1. Install the tools: `pip install pandas openpyxl matplotlib notebook`
2. Download the data and change the `D:\SalesLens\Data` path in the notebooks to your own folder.
3. Run `01_analysis.ipynb` first. It makes the clean file that `02_sql.ipynb` needs.

## Author

Saqib Hassan Khan: [Portfolio](https://saqibhassankhan553.github.io) | [GitHub](https://github.com/saqibhassankhan553) | [LinkedIn](https://www.linkedin.com/in/saqib-hassan-khan-b21723435)
