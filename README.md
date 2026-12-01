# Child Poverty, Childhood Obesity and Life Expectancy Across English Local Authorities

An analysis of how child poverty relates to Year 6 obesity and female life expectancy across 145 upper-tier local authorities in England, using public data from OHID Fingertips. Written in R.

## Question

Do areas with more children in low-income families also have higher childhood obesity and shorter life expectancy, and where does Sutton sit among them?

## Key findings

- Areas with higher child poverty tended to have higher Year 6 obesity (r = 0.78). Child poverty explained about 61% of the variation between areas.
- Areas with higher child poverty tended to have lower female life expectancy (r = -0.85). Child poverty explained about 72% of the variation.
- Year 6 obesity and female life expectancy were also related (r = -0.73).
- Sutton has among the lowest child poverty (10.4%) and Year 6 obesity (18.2%) and a high female life expectancy (84.6 years). Its obesity is about 1.3 percentage points lower than the model predicts from its poverty level.

![Child poverty and Year 6 obesity](outputs/poverty_vs_obesity.png)

![Child poverty and female life expectancy](outputs/poverty_vs_life_expectancy.png)

These are area-level patterns. They do not show that poverty causes obesity or shorter life expectancy for any individual.

## Data

All data come from [OHID Fingertips](https://fingertips.phe.org.uk), published under the Open Government Licence. Please credit the Office for Health Improvement and Disparities (OHID) as the source.

| Indicator | ID | Period | Notes |
|---|---|---|---|
| Children in absolute low income families (under 16s) | 93701 | 2024/25 | Percentage |
| Life expectancy at birth, female (3-year range) | 90366 | 2023-25 | Based on provisional data |
| Year 6 prevalence of obesity (including severe obesity) | 90323 | 2025/26 | National Child Measurement Programme |

- **Geography:** Upper-tier local authorities in England (151 areas).
- **Downloaded:** [add date]
- **Raw files:** `data/raw/`

## Method

1. Read the three raw files and removed the England-level rows.
2. Joined the indicators by area code.
3. Removed six areas with missing values in at least one indicator (City of London, Cumbria, Isles of Scilly, North Yorkshire, Northamptonshire and Somerset), leaving 145 areas.
4. Calculated correlations between the three indicators.
5. Fitted simple linear regressions of Year 6 obesity and life expectancy on child poverty.
6. Plotted each relationship, highlighting Sutton.
7. Exported the cleaned dataset to `data/clean/fingertips_clean.csv`.

## Limitations

- **Ecological analysis:** Results describe areas, not individuals.
- **Different periods:** The three indicators cover slightly different years.
- **Provisional data:** Life expectancy figures are provisional.
- **Combined areas:** Hackney and the City of London, and Cornwall and the Isles of Scilly, are reported together by OHID.
- **Confounding:** Other factors, such as age profile and access to services, are not controlled for.
- **Simple models:** I used linear models and did not adjust for other variables.

## How to run

1. Clone the repository and open `child-health-inequalities.Rproj` in RStudio.
2. Install the packages: `install.packages(c("tidyverse", "janitor"))`.
3. Run `scripts/01_analysis.R`. The script reads from `data/raw/` and writes to `data/clean/` and `outputs/`.

## Repository structure
