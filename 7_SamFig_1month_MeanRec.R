#code to generate new figure 5 for Sobol's G function

rm(list=ls())
graphics.off()

setwd("/storage/group/pches/default/users/svr5482/Sensitivity_paper_revision")

if(dir.exists("Sam_Figures")==FALSE) dir.create("Sam_Figures")

source("0_library.R")
source("extra_functions.R")

# Load the required package for plotting
library(plot.matrix)
library(RColorBrewer)

# Tested dimension, method names, and evaluation time
tested_D_num <- c(2,5,10,15,20,30)
tested_D <- c("2D","5D","10D","15D","20D","30D")
tested_M <- c("AKMCS","BASS","Kriging","Sobol")
tested_eval_time <- c(0.001,0.01,0.1,1,10,60,600,3600,3600*10)
# Label of evaluation time
eval_time_lab <- c("1ms","10ms","0.1s","1s","10s","1min","10min","1h","10h")

load("./Ranking_Data/MeanTimescale_AllModels_RecApproach")

#textMat_meanBest[which(is.na(textMat_meanBest))]<- "NA"
#textMat_meanBest[which(is.na(Mean_Time_Best))]<- "NA"


Timescale_MeanRec[which(Timescale_MeanRec=="<1 week")]<- "<1 month"
Timescale_MeanRec[which(Timescale_MeanRec=="<2 days")]<- "<1 month"
Timescale_MeanRec[which(Timescale_MeanRec=="month+")]<- "1 month+"


#Figure 5 a
rownames(Timescale_MeanRec) <- tested_D_num
colnames(Timescale_MeanRec) <- eval_time_lab

# Color palette
cols<-c("turquoise", "red")
brks<-c("<1 month","1 month+")

pdf(file = "./Sam_Figures/Figure_1month_MeanRec.pdf",width = 12,height = 7)
par(mar=c(5,5,2.6,6))
plot(Timescale_MeanRec[nrow(Timescale_MeanRec):1, ],breaks = brks,
     xlab="Time of single run",ylab="Number of input parameters",col=cols,
     cex.lab=1.5,cex.axis=1,main="")
dev.off()
