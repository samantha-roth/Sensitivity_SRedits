#when does the fastest approach have a mean time taking a month or more?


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

Mean_Time_RecHymod<- rep(NA,9)
for(j in 1:9){
  if(j<7){
    Mean_Time_RecHymod[j]<- Mean_Time_Sobol[j]
  } else Mean_Time_RecHymod[j]<- Mean_Time_AKMCS[j]
}

Mean_Time_RecHymod_day<- Mean_Time_RecHymod/(60*60*24)
################################################################################
#SacSma10

load(paste0(folderpath,"/SacSma10/Mat_MeanBest"))
load(paste0(folderpath,"/SacSma10/textMat_MeanBest"))
load(paste0(folderpath,"/SacSma10/Summary_Time_Sobol"))
load(paste0(folderpath,"/SacSma10/Summary_Time_AKMCS"))
load(paste0(folderpath,"/SacSma10/Summary_Time_Kriging"))

Mean_Time_RecSACSMA<- rep(NA,9)
for(j in 1:9){
  if(j<=4) Mean_Time_RecSACSMA[j]<- Mean_Time_Sobol[j]
  if(j>4 & j<7) Mean_Time_RecSACSMA[j]<- mean(c(Mean_Time_AKMCS[j],Mean_Time_Kriging[j]))
  if(j>=7) Mean_Time_RecSACSMA[j]<- Mean_Time_AKMCS[j]
}

Mean_Time_RecSACSMA_day<- Mean_Time_RecSACSMA/(60*60*24)
################################################################################
#polynomial

load("./polynomial/Ranking_Data/Mat_MeanBest")
load("./polynomial/Ranking_Data/textMat_MeanBest")
load("./polynomial/Ranking_Data/Summary_Time_Sobol")
load("./polynomial/Ranking_Data/Summary_Time_AKMCS")
load("./polynomial/Ranking_Data/Summary_Time_BASS")
load("./polynomial/Ranking_Data/Summary_Time_Kriging")

Mean_Time_RecPoly<- matrix(NA,nrow=length(tested_D),ncol=length(tested_eval_time))
for (i in 1:(length(tested_D))){
  if(i<3){
    for(j in 1:9){
      if(j<7){
        Mean_Time_RecPoly[i,j]<- Mean_Time_Sobol[i,j]
      } else Mean_Time_RecPoly[i,j]<- Mean_Time_AKMCS[i,j]
    }
  }
  if(i>=3 & i<5){
    for(j in 1:9){
      if(j<=4) Mean_Time_RecPoly[i,j]<- Mean_Time_Sobol[i,j]
      if(j>4 & j<7) Mean_Time_RecPoly[i,j]<- mean(c(Mean_Time_AKMCS[i,j],Mean_Time_Kriging[i,j]))
      if(j>=7) Mean_Time_RecPoly[i,j]<- Mean_Time_AKMCS[i,j]
    }
  }
  if(i==5){
    for(j in 1:9){
      if(j<=4) Mean_Time_RecPoly[i,j]<- Mean_Time_Sobol[i,j]
      if(j>4) Mean_Time_RecPoly[i,j]<- Mean_Time_Kriging[i,j]
    }
  }
  if(i==length(tested_D)){
    for (j in 1:length(tested_eval_time)){
      if(j<=4) Mean_Time_RecPoly[i,j]<- Mean_Time_Sobol[i,j]
      if(j>4)  Mean_Time_RecPoly[i,j]<- NA
    }
  }
}

Mean_Time_RecPoly_day<- Mean_Time_RecPoly/(60*60*24)
################################################################################
#G func

load("./Ranking_Data/Mat_MeanBest")
load("./Ranking_Data/textMat_MeanBest")
load("./Ranking_Data/Summary_Time_Sobol")
load("./Ranking_Data/Summary_Time_AKMCS")
load("./Ranking_Data/Summary_Time_BASS")
load("./Ranking_Data/Summary_Time_Kriging")

Mean_Time_RecGfunc<- matrix(NA,nrow=length(tested_D),ncol=length(tested_eval_time))
for (i in 1:(length(tested_D))){
  if(i<3){
    for(j in 1:9){
      if(j<7){
        Mean_Time_RecGfunc[i,j]<- Mean_Time_Sobol[i,j]
      } else Mean_Time_RecGfunc[i,j]<- Mean_Time_AKMCS[i,j]
    }
  }
  if(i>=3 & i<5){
    for(j in 1:9){
      if(j<=4) Mean_Time_RecGfunc[i,j]<- Mean_Time_Sobol[i,j]
      if(j>4 & j<7) Mean_Time_RecGfunc[i,j]<- mean(c(Mean_Time_AKMCS[i,j],Mean_Time_Kriging[i,j]))
      if(j>=7) Mean_Time_RecGfunc[i,j]<- Mean_Time_AKMCS[i,j]
    }
  }
  if(i==5){
    for(j in 1:9){
      if(j<=4) Mean_Time_RecGfunc[i,j]<- Mean_Time_Sobol[i,j]
      if(j>4) Mean_Time_RecGfunc[i,j]<- Mean_Time_Kriging[i,j]
    }
  }
  if(i==length(tested_D)){
    for (j in 1:length(tested_eval_time)){
      if(j<=4) Mean_Time_RecGfunc[i,j]<- Mean_Time_Sobol[i,j]
      if(j>4)  Mean_Time_RecGfunc[i,j]<- NA
    }
  }
}

Mean_Time_RecGfunc_day<- Mean_Time_RecGfunc/(60*60*24)
################################################################################

Mean_Times_All<- matrix(NA,nrow=length(tested_D),ncol=length(tested_eval_time))

for (i in 1:(length(tested_D))){
  print(paste0(tested_D[i]))
  for (j in 1:length(tested_eval_time)){
    
    print(paste0(eval_time_lab[j]))
    
    if(tested_D_num[i]==5){
      Mean_Times_All[i,j]<- mean(c(Mean_Time_RecHymod[j],Mean_Time_RecGfunc[i,j], Mean_Time_RecPoly[i,j]))
    }
    if(tested_D_num[i]==10){
      Mean_Times_All[i,j]<- mean(c(Mean_Time_RecSACSMA[j],Mean_Time_RecGfunc[i,j], Mean_Time_RecPoly[i,j]))
    }else {
      if(!is.na(Mean_Time_RecGfunc[i,j])) Mean_Times_All[i,j]<- mean(c(Mean_Time_RecGfunc[i,j],Mean_Time_RecPoly[i,j]))
    }
    
  }
}
#identify when the best approach on average for any of the models has a mean time of over 1 month
Mean_Times_All_day<- matrix(NA,nrow=length(tested_D),ncol=length(tested_eval_time))

for (i in 1:(length(tested_D))){
  print(paste0(tested_D[i]))
  for (j in 1:length(tested_eval_time)){
    
    print(paste0(eval_time_lab[j]))
    
    if(tested_D_num[i]==5){
      Mean_Times_All_day[i,j]<- mean(c(Mean_Time_RecHymod_day[j],Mean_Time_RecGfunc_day[i,j], Mean_Time_RecPoly_day[i,j]))
    }
    if(tested_D_num[i]==10){
      Mean_Times_All_day[i,j]<- mean(c(Mean_Time_RecSACSMA_day[j],Mean_Time_RecGfunc_day[i,j], Mean_Time_RecPoly_day[i,j]))
    }else {
      if(!is.na(Mean_Time_RecGfunc_day[i,j])) Mean_Times_All_day[i,j]<- mean(c(Mean_Time_RecGfunc_day[i,j],Mean_Time_RecPoly_day[i,j]))
    }
    
  }
}


################################################################################

Mean_Times_All_hr<- Mean_Times_All/3600
Mean_Times_All_day<- Mean_Times_All_hr/24
Mean_Times_All_yr<- Mean_Times_All_day/365

Timescale_MeanRec<- matrix(NA,nrow=nrow(Mean_Times_All),ncol=ncol(Mean_Times_All))
for(i in 1:nrow(Mean_Times_All)){
  for(j in 1:ncol(Mean_Times_All)){
    if(!is.na(Mean_Times_All[i,j])){
      if(Mean_Times_All[i,j]<60) Timescale_MeanRec[i,j]<- "second"
      if(Mean_Times_All[i,j]>=60 & Mean_Times_All[i,j]<3600) Timescale_MeanRec[i,j]<- "minute"
      if(Mean_Times_All_hr[i,j]>=1 & Mean_Times_All_hr[i,j]<24) Timescale_MeanRec[i,j]<- "hour"
      if(Mean_Times_All_day[i,j]>=1 & Mean_Times_All_day[i,j]<7) Timescale_MeanRec[i,j]<- "day"
      if(Mean_Times_All_day[i,j]>=7 & Mean_Times_All_day[i,j]<28) Timescale_MeanRec[i,j]<- "week"
      if(Mean_Times_All_day[i,j]>=28 & Mean_Times_All_day[i,j]<365) Timescale_MeanRec[i,j]<- "month"
      if(Mean_Times_All_yr[i,j]>=1 & Mean_Times_All_yr[i,j]<10) Timescale_MeanRec[i,j]<- "year"
      if(Mean_Times_All_yr[i,j]>=10) Timescale_MeanRec[i,j]<- "decade"
    }
  }
}


Timescale_MeanRec[6,5:9]<- "month"

save(Timescale_MeanRec,file="./Ranking_Data/MeanTimescale_AllModels_RecApproach")

################################################################################
Mean_Month_All<- ifelse(Mean_Times_All_day>=28,1,0)
Mean_Month_All[which(is.na(Mean_Month_All))]<- 1

Mean_Month_All

save(Mean_Times_All_day,file="./Ranking_Data/MeanTimes_AllModels_RecApproach_day")
save(Mean_Month_All,file="./Ranking_Data/MeanTimes_AllModels_RecApproach_over1month")