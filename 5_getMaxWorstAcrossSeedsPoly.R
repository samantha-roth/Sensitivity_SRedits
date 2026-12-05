#find which approach has the slowest max time for the polynomial function

rm(list=ls())
graphics.off()

setwd("/storage/group/pches/default/users/svr5482/Sensitivity_paper_revision/polynomial")

source("0_libraryPoly.R")
source("/storage/group/pches/default/users/svr5482/Sensitivity_paper_revision/extra_functions.R")

# Tested dimension, method names, and evaluation time
tested_D_num <- c(2,5,10,15,20,30)
tested_D <- c("2D","5D","10D","15D","20D","30D")
tested_M <- c("Kriging","AKMCS","BASS")
tested_eval_time <- c(0.001,0.01,0.1,1,10,60,600,3600,3600*10)
# Label of evaluation time
eval_time_lab <- c("1ms","10ms","0.1s","1s","10s","1min","10min","1h","10h")

# Compare the mean times across all approaches
load(paste0("./Ranking_Data/Summary_Time_Sobol"))
load(paste0("./Ranking_Data/Summary_Time_BASS"))
load(paste0("./Ranking_Data/Summary_Time_Kriging"))
load(paste0("./Ranking_Data/Summary_Time_AKMCS"))

# Compare the mean times across all approaches
Mat_MaxWorst <- Max_Time_Sobol
textMat_MaxWorst <- matrix(NA,nrow=nrow(Mat_MaxWorst),ncol=ncol(Mat_MaxWorst))
for (i in 1:(length(tested_D))){
  for (j in 1:length(tested_eval_time)){
    
    Mat_MaxWorst[i,j] <- max(Max_Time_AKMCS[i,j],Max_Time_BASS[i,j],
                             Max_Time_Kriging[i,j],Max_Time_Sobol[i,j],na.rm=TRUE)
    
    if (Mat_MaxWorst[i,j]==Max_Time_AKMCS[i,j]) textMat_MaxWorst[i,j] <- "AKMCS"
    
    if (Mat_MaxWorst[i,j]==Max_Time_BASS[i,j]) textMat_MaxWorst[i,j] <- "BASS"
    
    if (Mat_MaxWorst[i,j]==Max_Time_Kriging[i,j]) textMat_MaxWorst[i,j] <- "Kriging"
    
    if (Mat_MaxWorst[i,j]==Max_Time_Sobol[i,j]) textMat_MaxWorst[i,j] <- "Sobol"
    
  }
}

rownames(textMat_MaxWorst) <- tested_D_num
colnames(textMat_MaxWorst) <- eval_time_lab

save(Mat_MaxWorst,file="./Ranking_Data/Mat_MaxWorst")
save(textMat_MaxWorst,file="./Ranking_Data/textMat_MaxWorst")
print(textMat_MaxWorst)
