

rm(list = ls())
graphics.off()

library(ggplot2)

source("0_library.R")
# source("bass_mcmc_size.R")
source("check_T_convergence.R")

n_nodes<- 4
n_dims<- 5

# Tested dimension
tested_D_num <- c(2,5,10,15,20,30)
tested_D <- c("2D","5D","10D","15D","20D","30D")
load(paste0(folderpath,"/cv_error_summary_AKMCS"))
load(paste0(folderpath,"/cv_error_summary_BASS"))
load(paste0(folderpath,"/cv_error_summary_Kriging"))

################################################################################
#create dataframes

#RMSE
RMSE_BASS<- RMSE_BASS[-6,]

RMSE_df<- data.frame(
  RMSE= c(c(RMSE_AKMCS),c(RMSE_BASS),c(RMSE_Kriging)),
  Node= as.character(rep(rep(1:4,each=n_dims),3)),
  Parameters= c(rep(rep(1:5,n_nodes),3)),
  Method= c(rep("AKMCS",n_dims*n_nodes),rep("BASS",n_dims*n_nodes),rep("Kriging",n_dims*n_nodes))
)

#meanAE
meanAE_BASS<- meanAE_BASS[-6,]

meanAE_df<- data.frame(
  meanAE= c(c(meanAE_AKMCS),c(meanAE_BASS),c(meanAE_Kriging)),
  Node= as.character(rep(rep(1:4,each=n_dims),3)),
  Parameters= c(rep(rep(1:5,n_nodes),3)),
  Method= c(rep("AKMCS",n_dims*n_nodes),rep("BASS",n_dims*n_nodes),rep("Kriging",n_dims*n_nodes))
)

#medianAE

medianAE_BASS<- medianAE_BASS[-6,]

medianAE_df<- data.frame(
  medianAE= c(c(medianAE_AKMCS),c(medianAE_BASS),c(medianAE_Kriging)),
  Node= as.character(rep(rep(1:4,each=n_dims),3)),
  Parameters= c(rep(rep(1:5,n_nodes),3)),
  Method= c(rep("AKMCS",n_dims*n_nodes),rep("BASS",n_dims*n_nodes),rep("Kriging",n_dims*n_nodes))
)

#maxAE
maxAE_BASS<- maxAE_BASS[-6,]

maxAE_df<- data.frame(
  maxAE= c(c(maxAE_AKMCS),c(maxAE_BASS),c(maxAE_Kriging)),
  Node= as.character(rep(rep(1:4,each=n_dims),3)),
  Parameters= c(rep(rep(1:5,n_nodes),3)),
  Method= c(rep("AKMCS",n_dims*n_nodes),rep("BASS",n_dims*n_nodes),rep("Kriging",n_dims*n_nodes))
)

#quantile90AE
quantile90AE_BASS<- quantile90AE_BASS[-6,]

quantile90AE_df<- data.frame(
  quantile90AE= c(c(quantile90AE_AKMCS),c(quantile90AE_BASS),c(quantile90AE_Kriging)),
  Node= as.character(rep(rep(1:4,each=n_dims),3)),
  Parameters= c(rep(rep(1:5,n_nodes),3)),
  Method= c(rep("AKMCS",n_dims*n_nodes),rep("BASS",n_dims*n_nodes),rep("Kriging",n_dims*n_nodes))
)

#quantile95AE
quantile95AE_BASS<- quantile95AE_BASS[-6,]

quantile95AE_df<- data.frame(
  quantile95AE= c(c(quantile95AE_AKMCS),c(quantile95AE_BASS),c(quantile95AE_Kriging)),
  Node= as.character(rep(rep(1:4,each=n_dims),3)),
  Parameters= c(rep(rep(1:5,n_nodes),3)),
  Method= c(rep("AKMCS",n_dims*n_nodes),rep("BASS",n_dims*n_nodes),rep("Kriging",n_dims*n_nodes))
)

#medianE
medianE_BASS<- medianE_BASS[-6,]

medianE_df<- data.frame(
  medianE= c(c(medianE_AKMCS),c(medianE_BASS),c(medianE_Kriging)),
  Node= as.character(rep(rep(1:4,each=n_dims),3)),
  Parameters= c(rep(rep(1:5,n_nodes),3)),
  Method= c(rep("AKMCS",n_dims*n_nodes),rep("BASS",n_dims*n_nodes),rep("Kriging",n_dims*n_nodes))
)


################################################################################
#create plots

#meanAE
ggplot(meanAE_df, aes(x = Parameters, y = meanAE, color = Method)) +
  geom_point() + 
  ylab("Mean Absolute Error") + 
  xlab("Number of Parameters") +
  theme_bw()

#medianAE
ggplot(medianAE_df, aes(x = Parameters, y = medianAE, color = Method)) +
  geom_point() + 
  ylab("Median Absolute Error") + 
  xlab("Number of Parameters") +
  theme_bw()


#quantile90AE
ggplot(quantile90AE_df, aes(x = Parameters, y = quantile90AE, color = Method)) +
  geom_point() + 
  ylab("90th Percentile Absolute Error") + 
  xlab("Number of Parameters") +
  theme_bw()

#quantile95AE
ggplot(quantile95AE_df, aes(x = Parameters, y = quantile95AE, color = Method)) +
  geom_point() + 
  ylab("95th Percentile Absolute Error") + 
  xlab("Number of Parameters") +
  theme_bw()

#maxAE
ggplot(maxAE_df, aes(x = Parameters, y = maxAE, color = Method)) +
  geom_point() + 
  ylab("Maximum Absolute Error") + 
  xlab("Number of Parameters") +
  theme_bw()

#medianE
ggplot(medianE_df, aes(x = Parameters, y = medianE, color = Method)) +
  geom_point() + 
  ylab("Median Error") + 
  xlab("Number of Parameters") +
  theme_bw()


