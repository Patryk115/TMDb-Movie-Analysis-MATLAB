# TMDb Movie Database Statistical Analysis

A comprehensive statistical study of "The Movie Database" (TMDb), analyzing a curated dataset of films to identify patterns, correlations, and success drivers in the global film industry. The project utilizes advanced statistical testing, predictive modeling, and machine learning clustering implemented in **MATLAB**.

> **Note:** The full 25-page technical report with detailed interpretations and visualizations is available in this repository as `Raport_Analiza_TMDb.pdf`.

---

## Key Research Findings

* **Financial Drivers**: There is a strong positive correlation ($r = 0.7029$) between a movie's budget and its revenue. Higher financial investments are statistically linked to significantly higher income.
* **Engagement**: Budget also significantly impacts the number of user votes ($r = 0.5864$), suggesting that larger productions attract higher audience engagement.
* **Language & Ratings**: The original language of a film has a statistically significant impact on its average rating ($p = 0.0063$). Significant differences were observed between specific language pairs, such as Russian and Japanese.
* **Temporal Success**: The production year significantly influences revenue ($p \approx 1.58 \times 10^{-10}$), reflecting changes in technology, distribution strategies, and market trends over time.
* **Predictive Power**: The developed linear regression model explains approximately **71.5%** of the variance in movie revenue.

---

## Methodology & Tools

The project was executed in three major stages using the **MATLAB Statistics and Machine Learning Toolbox**:

### 1. Descriptive Statistics & Hypothesis Testing
* Calculated means, variances, and standard deviations for key metrics including votes, revenue, runtime, budget, and popularity.
* Performed **Lilliefors tests** to verify data normality, concluding that most parameters do not follow a normal distribution.
* Applied non-parametric **Kruskal-Wallis ANOVA** and **Tukey's HSD** tests for cross-group comparisons regarding language and release years.
* Utilized **Bootstrapping** (3,000 samples) to estimate 95% confidence intervals and standard errors for correlation coefficients.

### 2. Predictive Modeling (Regression)
* Evaluated Linear, Quadratic, and Interaction models to predict revenue.
* Developed a multiple linear regression model: $$Y = \beta_0 + \beta_1 X_1 + \dots + \beta_5 X_5$$.
* Performed residual analysis to verify model assumptions, identifying outliers and potential heteroscedasticity.

### 3. Market Segmentation (Clustering)
Identified 6 distinct film clusters using multiple machine learning techniques:
* **Hierarchical Clustering**: Used Ward's method to create a dendrogram of movie relationships.
* **Gaussian Mixture Models (GMM)**: Segregated films based on the probability of belonging to specific success tiers.
* **K-Means Clustering**: Employed Manhattan distance to group films by budget, revenue, and popularity.
* **Silhouette Analysis**: Evaluated clustering quality to ensure distinct group separation.

---

## Project Structure

* `data/` – Contains the processed datasets in Excel format (`f.xlsx`, `f1.xlsx`, `f3.xlsx`).
* `src/` – MATLAB source code scripts:
    * `statystykaOpisowa.m` – Descriptive stats, hypothesis testing, and bootstrapping.
    * `Grupowanie.m` – Clustering algorithms and silhouette plots.
    * `AnalizaRegresji.m` – Regression model training and evaluation.
* `Raport_Analiza_TMDb.pdf` – The full 25-page research report.
* `README.md` – Project overview and summary.

---

## Installation & Usage

### Required Software
* **MATLAB** (Recommended R2022b or newer).
* **Statistics and Machine Learning Toolbox** (Essential for ANOVA, Clustering, and Regression).

1.  Clone this repository to your local machine.
2.  Ensure you have **MATLAB** installed with the *Statistics and Machine Learning Toolbox*.
3.  Open MATLAB and set the project folder as your current working directory.
4.  Run any script from the `src/` folder. The scripts are pre-configured to automatically load data from the `data/` subdirectory.
