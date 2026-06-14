
install.packages('Hmisc')
install.packages('rms')
library(Hmisc)
data=spss.get("F:/UKB/new/zchabu.sav")

data$race2 <- factor(data$race2)

data$edu <-factor (data$edu)


data$smoking <-factor (data$smoking)
data$drinking <-factor (data$drinking)
data$rou <-factor (data$rou)
data$CVD <-factor (data$CVD)


data$drug1 <-factor (data$drug1)

library(ggplot2)
library(rms)   # Package needed for restricted cubic splines

# Data Environment Settings
dd <- datadist(data) # Set the data environment for the subsequent program
options(datadist = 'dd') # Set the data environment for the subsequent program
metabolites <- colnames(data)[23:282]

# 拟合模型
res.df <- data.frame()
for (metabolite in metabolites) {
  fit<- cph(Surv(time,depression) ~rcs(get(metabolite), 4) + age22 + sex +  edu+TDI+
              smoking+drinking+ rou+fruit+vegetable+CVD +met 
            +sleep
            +diabetes+hypertension, data=data)
  
  # Nonlinear test
  # P<0.05 indicates the existence of a nonlinear relationship
  res <- as.data.frame(anova(fit))
  tmp.df <- data.frame(
    name = metabolite,
    pvalue = res$P[1],
    npvalue = res$P[2]
  )
  
  res.df <- rbind(res.df, tmp.df)
}

library(openxlsx)

# Write to Excel using openxlsx
openxlsx::write.xlsx(res.df, "F:/UKB/new/RCS.xlsx")


#Create a single RCS
library(Hmisc)
data=spss.get("F:/UKB/new/chabu.sav")

data$race2 <- factor(data$race2)

data$edu <-factor (data$edu)


data$smoking <-factor (data$smoking)
data$drinking <-factor (data$drinking)
data$rou <-factor (data$rou)
data$CVD <-factor (data$CVD)


data$drug1 <-factor (data$drug1)



library(rms)
library(ggplot2)

# Data Environment Settings
dd <- datadist(data) # Set the data environment for the subsequent program
options(datadist = 'dd') # Set the data environment for the subsequent program


# The Cox regression model was constructed, including restrictive cubic splines
fit <- cph(Surv(time, depression) ~ rcs(FCSHDL0, 4) + age22 + sex + edu + TDI +
             smoking + drinking + rou + fruit + vegetable + CVD + met +
             sleep + diabetes + hypertension, data = data)


# Obtain the predicted HR and confidence interval
HR <- Predict(fit, FCSHDL0, fun = exp, ref.zero = TRUE)

# Draw a restricted cubic spline plot
ggplot() +
  geom_line(data = HR, aes(x = FCSHDL0, y = yhat),
            linetype = "solid", size = 1, alpha = 0.7, colour = "#0070b9") +
  geom_ribbon(data = HR, 
              aes(x = FCSHDL0, ymin = lower, ymax = upper),
              alpha = 0.1, fill = "#0070b9") +
  theme_classic() +
  geom_hline(yintercept = 1, linetype = 2, size = 1) +
  geom_vline(xintercept = 0.115, linetype = "dashed", size = 1, color = "blue") + 
  labs(title = "MDD Risk", x = "FCSHDL0", y = "HR (95% CI)")