#code to generate recommendations based on all considered criteria
#to be used as graphical abstract 

rm(list=ls())
graphics.off()

if(dir.exists("Sam_Figures")==FALSE) dir.create("Sam_Figures")

source("0_library.R")
source("extra_functions.R")

# Load the required package for plotting
library(plot.matrix)
library(RColorBrewer)

# Tested dimension, method names, and evaluation time
tested_D_num <- c(2,5,10,15,20,30)
tested_D <- c("2D","5D","10D","15D","20D","30D")
tested_M <- c("Kriging","AKMCS","BASS")
tested_eval_time <- c(0.001,0.01,0.1,1,10,60,600,3600,3600*10)
# Label of evaluation time
eval_time_lab <- c("1ms","10ms","0.1s","1s","10s","1min","10min","1h","10h")

#load matrix saying which is the fastest on average for all models
load("./Ranking_Data/text_meanBestAllMod")
text_meanBestAllMod[which(is.na(text_meanBestAllMod))]<- "None"

# Row names and column names of the plot
rownames(text_meanBestAllMod) <- tested_D_num
colnames(text_meanBestAllMod) <- eval_time_lab

text_rec<- text_meanBestAllMod

#load where Sobol is fast enough relative to other approaches
load("./Ranking_Data/textMat_SobolMaxEnough_All")

text_rec[which(textMat_SobolMaxEnough_All=="Yes")]<- "Sobol"

text_rec[5,8:9]<- "None" #AKMCS isn't accurate enough here
text_rec[4,4]<- "None" #I don't trust this one-off Sobol

text_recommend<- text_rec
text_recommend[text_rec=="Sobol"]<- "Standard"
# text_recommend[text_recommendations=="AKMCS"]<- "Kriging and Adaptive Sampling"
text_recommend[text_rec=="None"]<- "Varies"


#10-15 parameters, 1s to 1min: Kriging or AKMCS could be recommended. 
text_recommend[3:4,5:6]<- "AKMCS/Kriging"

#20 parameters, 1s to 10hr: Kriging can be recommended
text_recommend[5,5:9]<- "Kriging"

#30 parameters and 1ms to 1s: standard Sobol’ can be recommended
text_recommend[6,3:4]<- "Standard"
text_recommend[3:5,4]<- "Standard"

#30 parameters and 10s or more: no approach consistently takes less than a month. 
#If you want to do any kind of Sobol’ sensitivity analysis in less than 1 month, parallel computing is required.
text_recommend[6,5:9]<- "ParallelNotA"
text_recommend[5,9]<- "ParallelKriging"
text_recommend[4,9]<- "ParallelAKMCS"
text_recommend[3,9]<- "ParallelAKMCS"


#Purple: Sobol’
#Orange: AKMCS
#Magenta: BASS
#Blue: Kriging or AKMCS
#Yellow: Kriging

# Color palette
#cols<-brewer.pal(n = 3, name = "Set3")
cols<-c("purple","orange","#FFA50066","turquoise","blue","#0000FF80","white")


pdf(file = "./Sam_Figures/RecommendedApproach3.pdf",width = 12,height = 7)
par(mar=c(5,5,2.6,6))
plot(text_recommend[nrow(text_recommend):1, ],
     breaks = c("Standard","AKMCS","ParallelAKMCS","AKMCS/Kriging",
                "Kriging","ParallelKriging","ParallelNotA"),
     xlab="Model run time",ylab="Number of model parameters",col=cols,
     main="Which Sobol' sensitivity analysis approach do we recommend?",
     cex.main=1.5,cex.lab=1.5,cex.axis=1)
dev.off()