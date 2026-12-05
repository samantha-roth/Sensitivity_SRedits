#when does the fastest approach take a month or more?


#get fastest on average for Hymod

rm(list=ls())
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


load("./Ranking_Data/text_meanBestAllMod")

################################################################################
#Hymod

load(paste0(folderpath,"/Hymod/Mat_MeanBest"))
load(paste0(folderpath,"/Hymod/textMat_MeanBest"))

load(paste0(folderpath,"/Hymod/Summary_Time_Sobol"))
load(paste0(folderpath,"/Hymod/Summary_Time_AKMCS"))

Max_Time_BestHymod<- rep(NA,9)
for(i in 1:9){
  if(textMat_MeanBest[1,i]=="Sobol") Max_Time_BestHymod[i]<- Max_Time_Sobol[i]
  if(textMat_MeanBest[1,i]=="AKMCS") Max_Time_BestHymod[i]<- Max_Time_AKMCS[i]
}

Max_Time_BestHymod_days<- Max_Time_BestHymod/(60*60*24)
################################################################################
#SacSma10

load(paste0(folderpath,"/SacSma10/Mat_MeanBest"))
load(paste0(folderpath,"/SacSma10/textMat_MeanBest"))
load(paste0(folderpath,"/SacSma10/Summary_Time_Sobol"))
load(paste0(folderpath,"/SacSma10/Summary_Time_AKMCS"))

Max_Time_BestSACSMA<- rep(NA,9)
for(i in 1:9){
  if(textMat_MeanBest[1,i]=="Sobol") Max_Time_BestSACSMA[i]<- Max_Time_Sobol[i]
  if(textMat_MeanBest[1,i]=="AKMCS") Max_Time_BestSACSMA[i]<- Max_Time_AKMCS[i]
}

Max_Time_BestSACSMA_days<- Max_Time_BestSACSMA/(60*60*24)
################################################################################
#polynomial

load("./polynomial/Ranking_Data/Mat_MeanBest")
load("./polynomial/Ranking_Data/textMat_MeanBest")
load("./polynomial/Ranking_Data/Summary_Time_Sobol")
load("./polynomial/Ranking_Data/Summary_Time_AKMCS")
load("./polynomial/Ranking_Data/Summary_Time_BASS")
load("./polynomial/Ranking_Data/Summary_Time_Kriging")

Max_Time_BestPoly<- matrix(NA,nrow=length(tested_D),ncol=length(tested_eval_time))
for (i in 1:(length(tested_D))){
  if(i<length(tested_D)){
    for (j in 1:length(tested_eval_time)){
      if(textMat_MeanBest[i,j]=="Sobol") Max_Time_BestPoly[i,j]<- Max_Time_Sobol[i,j]
      if(textMat_MeanBest[i,j]=="AKMCS") Max_Time_BestPoly[i,j]<- Max_Time_AKMCS[i,j]
      if(textMat_MeanBest[i,j]=="BASS") Max_Time_BestPoly[i,j]<- Max_Time_BASS[i,j]
      if(textMat_MeanBest[i,j]=="Kriging") Max_Time_BestPoly[i,j]<- Max_Time_Kriging[i,j]
      
    }
  } else{
    for (j in 1:length(tested_eval_time)){
      Max_Time_BestPoly[i,j]<- Max_Time_Sobol[i,j] 
      }
    }
}

Max_Time_BestPoly_days<- Max_Time_BestPoly/(60*60*24)
################################################################################
#G func

load("./Ranking_Data/Mat_MeanBest")
load("./Ranking_Data/textMat_MeanBest")
load("./Ranking_Data/Summary_Time_Sobol")
load("./Ranking_Data/Summary_Time_AKMCS")
load("./Ranking_Data/Summary_Time_BASS")
load("./Ranking_Data/Summary_Time_Kriging")

textMat_MeanBest[6,1:4]<- "Sobol"

Max_Time_BestGfunc<- matrix(NA,nrow=length(tested_D),ncol=length(tested_eval_time))
for (i in 1:(length(tested_D))){
  print(paste0(tested_D[i]))
  for (j in 1:length(tested_eval_time)){
    print(paste0(eval_time_lab[j]))
    if(!is.na(textMat_MeanBest[i,j])){
      if(textMat_MeanBest[i,j]=="Sobol") Max_Time_BestGfunc[i,j]<- Max_Time_Sobol[i,j]
      if(textMat_MeanBest[i,j]=="AKMCS") Max_Time_BestGfunc[i,j]<- Max_Time_AKMCS[i,j]
      if(textMat_MeanBest[i,j]=="BASS") Max_Time_BestGfunc[i,j]<- Max_Time_BASS[i,j]
      if(textMat_MeanBest[i,j]=="Kriging") Max_Time_BestGfunc[i,j]<- Max_Time_Kriging[i,j]
    } else Max_Time_BestGfunc[i,j]<- NA
  }
}

Max_Time_BestGfunc_days<- Max_Time_BestGfunc/(60*60*24)

################################################################################
#identify when the best approach on average for any of the models has a max time of over 1 month
Max_Times_All_days<- matrix(NA,nrow=length(tested_D),ncol=length(tested_eval_time))

for (i in 1:(length(tested_D))){
  print(paste0(tested_D[i]))
  for (j in 1:length(tested_eval_time)){
    
    print(paste0(eval_time_lab[j]))
    
    if(tested_D_num[i]==5){
      Max_Times_All_days[i,j]<- max(c(Max_Time_BestHymod_days[j],Max_Time_BestGfunc_days[i,j], Max_Time_BestPoly_days[i,j]))
      }
    if(tested_D_num[i]==10){
      Max_Times_All_days[i,j]<- max(c(Max_Time_BestSACSMA_days[j],Max_Time_BestGfunc_days[i,j], Max_Time_BestPoly_days[i,j]))
    }else {
      if(!is.na(Max_Time_BestGfunc_days[i,j])) Max_Times_All_days[i,j]<- max(c(Max_Time_BestGfunc_days[i,j],Max_Time_BestPoly_days[i,j]))
    }
    
  }
}

Max_Month_All<- ifelse(Max_Times_All_days>=28,1,0)
Max_Month_All[which(is.na(Max_Month_All))]<- 1

save(Max_Times_All_days,file="./Ranking_Data/MaxTimes_AllModels_FastestMeanApproach_days")
save(Max_Month_All,file="./Ranking_Data/MaxTimes_AllModels_FastestMeanApproach_over1month")
