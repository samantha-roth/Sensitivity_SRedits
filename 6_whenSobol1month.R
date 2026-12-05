# for what run times does Sobol' take less than 1 month when there are 30 parameters?

# Remove all existing environment and plots
rm(list = ls())
graphics.off()

setwd("/storage/group/pches/default/users/svr5482/Sensitivity_paper_revision")

source("0_library.R")
source("extra_functions.R")

# Tested dimension, method names, and evaluation time
tested_D_num <- c(2,5,10,15,20,30)
tested_D <- c("2D","5D","10D","15D","20D","30D")
tested_M <- c("Kriging","AKMCS","BASS")
tested_eval_time <- c(0.001,0.01,0.1,1,10,60,600,3600,3600*10)
# Label of evaluation time
eval_time_lab <- c("1ms","10ms","0.1s","1s","10s","1min","10min","1h","10h")

n_nodes<- 4

load(paste0("./Ranking_Data/Summary_Time_Sobol"))
Max_Time_Sobol_Gfunc_30D<- Max_Time_Sobol[6,]; rm(Max_Time_Sobol)
Max_Time_Sobol_Gfunc_30D_days<- Max_Time_Sobol_Gfunc_30D/(60*60*24)
names(Max_Time_Sobol_Gfunc_30D_days)<- eval_time_lab

load(paste0("./polynomial/Ranking_Data/Summary_Time_Sobol"))
Max_Time_Sobol_Poly_30D<- Max_Time_Sobol[6,]; rm(Max_Time_Sobol)
Max_Time_Sobol_Poly_30D_days<- Max_Time_Sobol_Poly_30D/(60*60*24)
names(Max_Time_Sobol_Poly_30D_days)<- eval_time_lab

Max_Time_Sobol_Gfunc_30D_days[3:5]

Max_Time_Sobol_Poly_30D_days[3:5]

Max_Time_Sobol_Gfunc_30D_days[6:9]

Max_Time_Sobol_Poly_30D_days[6:9]