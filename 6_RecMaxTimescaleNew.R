#when timescale is the max time for the recommended approach on?
#is it 1 month+?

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

Max_Time_RecHymod<- rep(NA,9)
for(j in 1:9){
  if(j<7){
    Max_Time_RecHymod[j]<- Max_Time_Sobol[j]
  } else Max_Time_RecHymod[j]<- Max_Time_AKMCS[j]
}

Max_Time_RecHymod_day<- Max_Time_RecHymod/(60*60*24)
################################################################################
#SacSma10

load(paste0(folderpath,"/SacSma10/Mat_MeanBest"))
load(paste0(folderpath,"/SacSma10/textMat_MeanBest"))
load(paste0(folderpath,"/SacSma10/Summary_Time_Sobol"))
load(paste0(folderpath,"/SacSma10/Summary_Time_AKMCS"))
load(paste0(folderpath,"/SacSma10/Summary_Time_Kriging"))

Max_Time_RecSACSMA<- rep(NA,9)
for(j in 1:9){
  if(j<=4) Max_Time_RecSACSMA[j]<- Max_Time_Sobol[j]
  if(j>4 & j<7) Max_Time_RecSACSMA[j]<- max(c(Max_Time_AKMCS[j],Max_Time_Kriging[j]))
  if(j>=7) Max_Time_RecSACSMA[j]<- Max_Time_AKMCS[j]
}

Max_Time_RecSACSMA_day<- Max_Time_RecSACSMA/(60*60*24)
################################################################################
#polynomial

load("./polynomial/Ranking_Data/Mat_MeanBest")
load("./polynomial/Ranking_Data/textMat_MeanBest")
load("./polynomial/Ranking_Data/Summary_Time_Sobol")
load("./polynomial/Ranking_Data/Summary_Time_AKMCS")
load("./polynomial/Ranking_Data/Summary_Time_BASS")
load("./polynomial/Ranking_Data/Summary_Time_Kriging")

Max_Time_RecPoly<- matrix(NA,nrow=length(tested_D),ncol=length(tested_eval_time))
for (i in 1:(length(tested_D))){
  if(i<3){
    for(j in 1:9){
      if(j<7){
        Max_Time_RecPoly[i,j]<- Max_Time_Sobol[i,j]
      } else Max_Time_RecPoly[i,j]<- Max_Time_AKMCS[i,j]
    }
  }
  if(i>=3 & i<5){
    for(j in 1:9){
      if(j<=4) Max_Time_RecPoly[i,j]<- Max_Time_Sobol[i,j]
      if(j>4 & j<7) Max_Time_RecPoly[i,j]<- max(c(Max_Time_AKMCS[i,j],Max_Time_Kriging[i,j]))
      if(j>=7) Max_Time_RecPoly[i,j]<- Max_Time_AKMCS[i,j]
    }
  }
  if(i==5){
    for(j in 1:9){
      if(j<=4) Max_Time_RecPoly[i,j]<- Max_Time_Sobol[i,j]
      if(j>4) Max_Time_RecPoly[i,j]<- Max_Time_Kriging[i,j]
    }
  }
  if(i==length(tested_D)){
    for (j in 1:length(tested_eval_time)){
      if(j<=4) Max_Time_RecPoly[i,j]<- Max_Time_Sobol[i,j]
      if(j>4)  Max_Time_RecPoly[i,j]<- NA
    }
  }
}

Max_Time_RecPoly_day<- Max_Time_RecPoly/(60*60*24)
################################################################################
#G func

load("./Ranking_Data/Mat_MeanBest")
load("./Ranking_Data/textMat_MeanBest")
load("./Ranking_Data/Summary_Time_Sobol")
load("./Ranking_Data/Summary_Time_AKMCS")
load("./Ranking_Data/Summary_Time_BASS")
load("./Ranking_Data/Summary_Time_Kriging")

Max_Time_RecGfunc<- matrix(NA,nrow=length(tested_D),ncol=length(tested_eval_time))
for (i in 1:(length(tested_D))){
  if(i<3){
    for(j in 1:9){
      if(j<7){
        Max_Time_RecGfunc[i,j]<- Max_Time_Sobol[i,j]
      } else Max_Time_RecGfunc[i,j]<- Max_Time_AKMCS[i,j]
    }
  }
  if(i>=3 & i<5){
    for(j in 1:9){
      if(j<=4) Max_Time_RecGfunc[i,j]<- Max_Time_Sobol[i,j]
      if(j>4 & j<7) Max_Time_RecGfunc[i,j]<- max(c(Max_Time_AKMCS[i,j],Max_Time_Kriging[i,j]))
      if(j>=7) Max_Time_RecGfunc[i,j]<- Max_Time_AKMCS[i,j]
    }
  }
  if(i==5){
    for(j in 1:9){
      if(j<=4) Max_Time_RecGfunc[i,j]<- Max_Time_Sobol[i,j]
      if(j>4) Max_Time_RecGfunc[i,j]<- Max_Time_Kriging[i,j]
    }
  }
  if(i==length(tested_D)){
    for (j in 1:length(tested_eval_time)){
      if(j<=4) Max_Time_RecGfunc[i,j]<- Max_Time_Sobol[i,j]
      if(j>4)  Max_Time_RecGfunc[i,j]<- NA
    }
  }
}

Max_Time_RecGfunc_day<- Max_Time_RecGfunc/(60*60*24)
################################################################################

Max_Times_All<- matrix(NA,nrow=length(tested_D),ncol=length(tested_eval_time))

for (i in 1:(length(tested_D))){
  print(paste0(tested_D[i]))
  for (j in 1:length(tested_eval_time)){
    
    print(paste0(eval_time_lab[j]))
    
    if(tested_D_num[i]==5){
      Max_Times_All[i,j]<- max(c(Max_Time_RecHymod[j],Max_Time_RecGfunc[i,j], Max_Time_RecPoly[i,j]))
    }
    if(tested_D_num[i]==10){
      Max_Times_All[i,j]<- max(c(Max_Time_RecSACSMA[j],Max_Time_RecGfunc[i,j], Max_Time_RecPoly[i,j]))
    }else {
      if(!is.na(Max_Time_RecGfunc[i,j])) Max_Times_All[i,j]<- max(c(Max_Time_RecGfunc[i,j],Max_Time_RecPoly[i,j]))
    }
    
  }
}
#identify when the best approach on average for any of the models has a max time of over 1 month
Max_Times_All_day<- matrix(NA,nrow=length(tested_D),ncol=length(tested_eval_time))

for (i in 1:(length(tested_D))){
  print(paste0(tested_D[i]))
  for (j in 1:length(tested_eval_time)){
    
    print(paste0(eval_time_lab[j]))
    
    if(tested_D_num[i]==5){
      Max_Times_All_day[i,j]<- max(c(Max_Time_RecHymod_day[j],Max_Time_RecGfunc_day[i,j], Max_Time_RecPoly_day[i,j]))
    }
    if(tested_D_num[i]==10){
      Max_Times_All_day[i,j]<- max(c(Max_Time_RecSACSMA_day[j],Max_Time_RecGfunc_day[i,j], Max_Time_RecPoly_day[i,j]))
    }else {
      if(!is.na(Max_Time_RecGfunc_day[i,j])) Max_Times_All_day[i,j]<- max(c(Max_Time_RecGfunc_day[i,j],Max_Time_RecPoly_day[i,j]))
    }
    
  }
}


################################################################################

Max_Times_All_hr<- Max_Times_All/3600
Max_Times_All_day<- Max_Times_All_hr/24
Max_Times_All_yr<- Max_Times_All_day/365

Timescale_MaxRec<- matrix(NA,nrow=nrow(Max_Times_All),ncol=ncol(Max_Times_All))
for(i in 1:nrow(Max_Times_All)){
  for(j in 1:ncol(Max_Times_All)){
    if(!is.na(Max_Times_All[i,j])){
      # if(Max_Times_All[i,j]<60) Timescale_MaxRec[i,j]<- "second"
      # if(Max_Times_All[i,j]>=60 & Max_Times_All[i,j]<3600) Timescale_MaxRec[i,j]<- "minute"
      if(Max_Times_All_day[i,j]<1) Timescale_MaxRec[i,j]<- "<1 day"
      if(Max_Times_All_day[i,j]>=1 & Max_Times_All_day[i,j]<7) Timescale_MaxRec[i,j]<- "<1 week"
      if(Max_Times_All_day[i,j]>=7 & Max_Times_All_day[i,j]<28) Timescale_MaxRec[i,j]<- "<1 month"
      if(Max_Times_All_day[i,j]>=28 & Max_Times_All_day[i,j]<365) Timescale_MaxRec[i,j]<- ">1 month"
      # if(Max_Times_All_yr[i,j]>=1 & Max_Times_All_yr[i,j]<10) Timescale_MaxRec[i,j]<- "year"
      # if(Max_Times_All_yr[i,j]>=10) Timescale_MaxRec[i,j]<- "decade"
    }
  }
}


Timescale_MaxRec[6,5:9]<- ">1 month"

save(Timescale_MaxRec,file="./Ranking_Data/MaxTimescale_AllModels_RecApproach")

################################################################################
Max_Month_All<- ifelse(Max_Times_All_day>=28,1,0)
Max_Month_All[which(is.na(Max_Month_All))]<- 1

Max_Month_All

save(Max_Times_All_day,file="./Ranking_Data/MaxTimes_AllModels_RecApproach_day")
save(Max_Month_All,file="./Ranking_Data/MaxTimes_AllModels_RecApproach_over1month")