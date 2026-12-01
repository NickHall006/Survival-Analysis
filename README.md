# Survival Analysis in R

Final presentation project for Data Science: an introduction to survival analysis, which models the time until an event happens when some observations are censored.

## What's in the script

`survival_analysis.R` uses the `lung` dataset (228 patients with advanced lung cancer) to show:

- **Censored data:** using `Surv()` to combine follow-up time and event status
- **Kaplan-Meier curves:** survival over time, overall and by sex (`survfit()`)
- **Log-rank test:** whether the curves for men and women differ (`survdiff()`)
- **Cox proportional hazards model:** the effect of age, sex and ECOG score on risk (`coxph()`)
- **Assumption check:** testing proportional hazards (`cox.zph()`)

## How to run it

1. Open `survival_analysis.R` in RStudio.
2. Run the whole script with **Ctrl+Shift+Enter** (Cmd+Shift+Enter on Mac).

It only needs the `survival` package, which comes installed with R.

## Key results

| Result | Value |
| --- | --- |
| Median survival, men | 270 days |
| Median survival, women | 426 days |
| Log-rank test (men vs. women) | p = 0.001 |
| Hazard ratio, female vs. male | 0.58 (42% lower risk) |
| Hazard ratio, per point worse ECOG | 1.59 (59% higher risk) |
| Hazard ratio, per year of age | 1.01 (not significant, p = 0.23) |

## Sources

- James, G., Witten, D., Hastie, T., & Tibshirani, R. (2021). *An Introduction to Statistical Learning* (2nd ed.), Chapter 11: Survival Analysis and Censored Data. Springer. [statlearning.com](https://www.statlearning.com)
- Therneau, T. M. *survival: Survival Analysis* (R package). [CRAN](https://cran.r-project.org/package=survival)
