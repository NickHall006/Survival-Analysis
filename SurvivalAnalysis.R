library(survival)

# Look at data
head(lung)
table(lung$status)   # 63 censored, 165 deaths
# Censored = we know they survived AT LEAST this long

# Surv() bundles time + event into one survival object
# + after a number means that observation was censored
head(Surv(lung$time, lung$status), 10)


# Kaplan-Meier curve: overall survival-
km_all <- survfit(Surv(time, status) ~ 1, data = lung)
km_all                 # median survival, about 310 days
summary(km_all, times = c(180, 365))   # survival at 6 months and 1 year

plot(km_all, xlab = "Days", ylab = "Probability of survival",
     main = "Kaplan-Meier Curve: All Patients", conf.int = TRUE)


# Kaplan-Meier curves by group
km_sex <- survfit(Surv(time, status) ~ sex, data = lung)
km_sex                 # median: men 270 days, women 426 days

plot(km_sex, col = c("steelblue", "darkorange"), lwd = 2, mark.time = TRUE,
     xlab = "Days", ylab = "Probability of survival",
     main = "Survival by Sex")
legend("topright", legend = c("Male", "Female"),
       col = c("steelblue", "darkorange"), lwd = 2, bty = "n")
# Tick marks on the curves = censored patients


# Log-rank test: are the curves different?
survdiff(Surv(time, status) ~ sex, data = lung)
# p = 0.001 -> the difference is statistically significant


# Cox proportional hazards model
# Like regression, but the outcome is the hazard (risk of the event
# at any moment). exp(coef) = hazard ratio.
cox <- coxph(Surv(time, status) ~ age + sex + ph.ecog, data = lung)
summary(cox)
# sex:     HR 0.58 -> women have ~42% lower hazard than men
# ph.ecog: HR 1.59 -> each 1-point worse rating = ~59% higher hazard
# age:     HR 1.01, p = 0.23 -> not significant once the others are included

# Hazard ratios with 95% confidence intervals
round(exp(cbind(HR = coef(cox), confint(cox))), 2)


# Check the proportional hazards assumption
# Cox assumes hazard ratios stay constant over time.
# Large p-values = no evidence the assumption is violated.
cox.zph(cox)


# Predict survival curves for new patients 
new_patients <- data.frame(age = c(60, 60), sex = c(1, 2), ph.ecog = c(1, 1))
pred <- survfit(cox, newdata = new_patients)
plot(pred, col = c("steelblue", "darkorange"), lwd = 2,
     xlab = "Days", ylab = "Predicted probability of survival",
     main = "Predicted Survival: 60-year-olds with ECOG = 1")
legend("topright", legend = c("Male", "Female"),
       col = c("steelblue", "darkorange"), lwd = 2, bty = "n")