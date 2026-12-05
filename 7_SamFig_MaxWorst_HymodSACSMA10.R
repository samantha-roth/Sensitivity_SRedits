#code to generate plot of which approach has the slowest max time for Hymod and SACSMA

rm(list=ls())
graphics.off()

setwd("/storage/group/pches/default/users/svr5482/Sensitivity_paper_revision")

if(dir.exists("Sam_Figures")==FALSE) dir.create("Sam_Figures")

# Load the required package for plotting
library(plot.matrix)
library(RColorBrewer)

# Tested dimension, method names, and evaluation time
tested_M <- c("Sobol","Kriging","AKMCS","BASS")
tested_eval_time <- c(0.001,0.01,0.1,1,10,60,600,3600,3600*10)
eval_time_lab <- c("1ms","10ms","0.1s","1s","10s","1min","10min","1h","10h")
tested_D_num <- c(5,10)
tested_D <- c("5D","10D")

################################################################################
#load results
source("0_library.R")

folder<- paste0(folderpath,"Hymod")
load(paste0(folder,"/textMat_MaxWorst"))
text_Hymod<- textMat_MaxWorst; rm(textMat_MaxWorst)

folder<- paste0(folderpath,"SacSma10")
load(paste0(folder,"/textMat_MaxWorst"))
text_SACSMA10<- textMat_MaxWorst; rm(textMat_MaxWorst)


################################################################################
#plot results

text_Hymod_SACSMA10<- rbind(text_Hymod,text_SACSMA10)

#Figure showing which approach is fastest on average where we know
rownames(text_Hymod_SACSMA10) <- tested_D_num
colnames(text_Hymod_SACSMA10) <- eval_time_lab
cols<-c("purple","orange","maroon","blue","white")

pdf(file = "./Sam_Figures/MaxSlowestAcrossSeeds_Hymod_SACSMA10.pdf",width = 12,height = 3.5)
par(mar=c(5,5,2.6,6))
plot(text_Hymod_SACSMA10[nrow(text_Hymod_SACSMA10):1, ],
     breaks = c("Sobol","AKMCS","BASS","Kriging","None"),
     xlab="Time of single run",ylab="Number of parameters",col=cols,
     cex.lab=1.5,cex.axis=1,main="")
dev.off()
