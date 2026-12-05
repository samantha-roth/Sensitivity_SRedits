The R packages in the format "`package` (version)" required for this analysis arerequired for this analysis are `sensobol` (1.1.5), `lhs` (1.2.0), `BASS` (1.3.1), `GPfit` (1.0-8), and `mcmcse` (1.5-0). 

Before installing the necessary R packages, we recommend updating R to version 4.4.2 and deleting any dependences for any of these R packages that were installed on an earlier version of R. This workflow has been tested using The Pennsylvania State University's ROAR high-performance computing system.

This analysis contains four options of computer models: Sobol's G function, a simple polynomial function, Hymod, and SAC-SMA. This analysis also contains six options of numbers of model parameters (2, 5, 10, 15, 20, 30) for the G function and the polynomial. When the number of parameters is 15 or more, obtaining sensitivity analysis results for the G function may take a very long time. We recommend using a high-performance computing system to run these codes.

## Quick reproducibility check

Reproducing the main results of the accompanying manuscript takes over a month. If you're not quite that patient, you can check that our code runs and produces the intended results for a single random seed and a smaller numbers of parameters (2, 5, 10). For the polynomial function, go to the `polynomial` folder and run the R scripts `1_2-10D.R`, `2_2-10D.R`, `3_2-10D.R`, and `4_2-10D.R` to use all sensitivity analysis approaches. Then run the R script `check2-10Dresults.R` and check whether your results are the same as those provided. We provide an example of how to do this on a Mac.
1. Open the terminal.
2. Use the `cd` command to make sure you are in the directory where the folder `Sensitivity_SRedits` is located.
3. Enter `cd Sensitivity_SRedits/polynomial`.
4. Enter `chmod +x run_all2-10D_node0.sh` to make your script executable.
5. Enter `./run_all2-10D_node0.sh` to execute the script. This script runs the aforementioned R scripts.
6. Lots of output will be generated tracking the progress of running each R script. To compare your results to ours, scroll all the way to the bottom of the output and see how "your rho" compares to "my rho" for each number of parameters (2, 5, 10) and approach (AKMCS, BASS, Kriging).


## Description of scripts

*Scripts that are called during the analysis*

1. `0_library.R` (`0_libraryHymod.R`, `0_librarySACSMA10par`, `polynomial/0_libraryPoly.R`) is the script that loads all the packages and defines the test models and the numbers of parameters to test. Edit this script to define the working directory. This script is called by the other scripts that perform sensitivity analysis and does not have to be run on its own. `0_library.R` corresponds to Sobol's G function, `0_libraryHymod.R` corresponds to Hymod,`0_librarySACSMA10par.R` corresponds to SACSMA, and `0_libraryPoly.R` in the `polynomial` folder corresponds to the polynomial function.

2. `Hymod.R` and `sacSma.R` contain code to run the two hydrological models.

3. `sobol_indices_boot.R` is a function that allows bootstrapping using sensobol package.

4. `bass_mcmc_size.R` fits the BASS emulator and ensures the Markov chain is run for long enough to obtain a satisfactory multivariate effective sample size.

5. `check_T_convergence.R` checks convergence of parameter rankings for the BASS emulator and adds more steps to the Markov chain until convergence has been reached.

*Scripts to run before the analysis* 

1. `install_packages.R` installs the necessary packages.
2. `get10SACSMApars.R` randomly selects 10 out of 13 SACSMA parameters to consider uncertain in our analysis.

*Scripts to run during the analysis*

Scripts marked with (NE) next to them are not essential to run to reproduce published results but may be informative for one's own analysis.

1. R Scripts starting with `1` to `4` perform Sobol' sensitivity sensitivity analysis. They record the first, second, and total order sensitivity indices for all parameters. They also record the parameter rankings and the number of samples from the model (or emulator) needed for the rankings to converge. For the emulation-based approaches, which start with a `2`, `3`, or `4`, they also record the amount of training data needed to fit the emulator. Finally, they record the amount of compute time needed for each step in the process.
    * Scripts starting with `1` perform standard Sobol' with no emulator.
    * Scripts starting with `2` perform Sobol' with a Kriging emulator.
    * Scripts starting with `3` perform Sobol' with a BASS emulator.
    * Scripts starting with `4` perform Sobol' with a Kriging emulator fit using adaptive sampling (AKMCS).
    * Scripts containing `NUMBERD` set the number of parameters to be NUMBER.
    * Scripts containing `diffseeds` vary the seed to see how results vary.
    * Scripts containing `SACSMA10` use the SACSMA model with 10 parameters.
    * Scripts containing `Hymod` use the Hymod model with 5 parameters.
    * Scripts containing `ptPT` are the PT continuation of an analysis that was cut off.
    * We submit shell scripts ending in `.sh` and `.sbatch` files run the corresponding R script. Appropriate specifications will vary by HPC system. We give examples of scripts used in this analysis in `1.sh`, `2_Hymod.sh`, `4_15D_diffseeds.sh`, `3_SACSMA10_mmESS100_diffseeds.sbatch`.

2. Scripts starting with 5_ compute quantities to compare the sensitivity analysis approaches based on their outputs.
    * Run `5_doesItFinish.R` (NE) to check which approaches finished running for which models and numbers of parameters.
    * Run `5_howLongTilNoFinish.R` (NE) to check the amount of compute time used when sensitivity analysis was never finished due to computational constraints.
    * Run scripts starting with the following in the following order:`5_computeTotalTimes` then `5_computeTimeStats`.
    * Run `5_bestFor30D.R` to identify a fastest approach if possible when there are 30 parameters and results don't always finish for the G function.
    * After that, you can run scripts starting with `5_getMeanBestAcrossSeeds` and `5_getMeanWorstAcrossSeeds`.
    * At this point, you can also run scripts starting with `5_getMaxWorstAcrossSeeds`
    * After running all of those, you can run `5_getMeanBestAllModels.R`, `5_getMeanWorstAllModels.R`, `5_getMaxWorstAllModels.R`, `5_getBiggestRangeAllSeedsAllModels.R`, `5_getSmallestRangeAllSeedsAllModels.R` (NE), and `getBestAllSeedsAndModels.R` (NE).
    * You do not need to wait until after running scripts that start with `5_computeTotalTimes` to run scripts starting with `5_getRankings`.
    * After running the scripts startings with `5_getRankings`, you can run the scripts starting with `5_getRho`. Scripts that start with `5_getRho` and end with `0.05` (NE) such as `5_getRho_SACSMA10_0.05.R` remove parameters with total sensitivity indices less than 0.05 from the calculations to consider how removing the effects of unimportant parameters changes results. We find results are practically the same.

3. Scripts starting with 6_ compare sensitivity analysis approaches using the computed quantities.
    * Scripts starting with `6_compareMeanFastestToSobol` compare how much time is needed on average by the mean fastest approach to both the mean and max standard Sobol' times.
    * `6_whereSobolEnoughAllModels.R` identifies for which combinations of model run time and number of parameters, Sobol' is fast enough for computer models considered.
    * `6_compareRhosAcrossModels.R` and `6_compareRhosAcrossModels_0.05.R` (NE) compare how well the rankings produced by each of the emulation-based approaches match the rankings given by standard Sobol'.
    * `6_RecMaxTimescaleNew.R` calculates the maximum amount of time needed by the recommended approach and converts it to a common timescale (i.e. days, weeks, months). `6_RecMeanTimescaleNew.R` does the same thing with the mean amount of time needed by the recommended approach.

4. Scripts starting with 7_ generate plots to compare sensitivity analysis approaches.
    * Figure 2: `7_Fig2_MeanBests.R` produces Figure 2 in the manuscript which shows for what model run times and numbers of model runs there is a fastest approach across all models.
    * Figure 3: Scripts starting with `7_SamFig_MaxWorst` produce parts a, b, and c of Figure 3. `7_SamFig_MaxWorst_Gfunc.R` produces part a;  `7_SamFig_MaxWorst_Poly.R` produces part b, and `7_SamFig_MaxWorst_HymodSACSMA10.R` produces part c. These figures show which approach has the slowest maximum computational time across all random seeds for each computer model.
    * Figure 4: `7_SamFig_SobolEnough.R` produces Figure 4 in the manuscript which shows whether standard Sobol' is fast enough to justify not using an emulation-based approach.
    * Figure 5: `7_SamFig_Rec3.R` produces the Figure 5 in the manuscript. This figure communicates which approach or approaches we recommend (or do not recommend) and whether Sobol' sensivity analysis may take over a month even using the recommended approach.
    * `7_GraphicalAbstract_Recommendations.R` produces the figure in the graphical abstract showing which approach we recommend.
    * Figure S1 (supplementary material): `7_SamFig_1month_MaxRec.R` produces Figure S1, which says whether the recommended approach's maximum time needed was >1 month.
    * Figure S2 (supplementary material): `7_SamFig_Timescale_MeanRec.R` provides the mean computational time needed by the recommended approach or approaches in terms of timescale.
    * Figure S3 (supplementary material): Scripts starting with `7_Fig3` produce parts a, b, and c of Figure S3. `7_Fig3a_G_Mean.R` produces part a; `7_Fig3b_Poly_Mean.R` produces part b, and `7_Fig3c_Hymod_SACSMA10_Mean.R` produces part c. These figures show how much time using the fastest approach saves on average compared to the slowest approach for each model.
    * Figure S4 (supplementary material): `7_Fig4_BiggestRangeTextMat.R` produces Figure S4 which shows which approach has the most variable computational needs across all models and seeds.
    * Scripts starting with `7_FigSupplement` produce parts a, b, and c of a figure that used to be in the supplementary material which shows how long Sobol' sensitivity analysis takes using the fastest approach for (a) the G function, (b) the polynomial, (c) Hymod, and (c) SACSMA.

*Scripts to run for additional checks*
1. decomposeTotalTimes.R analyzes what steps of sensitivity analysis take longest and shortest for each method and how the time needed for different steps varies between methods.

## Description of data and figures

1. `arnosubbiano.rda` contains data to run Hymod.
2. `SacSma_dataframe` contains data to run SACSMA.
3. The folder `Compare` contains the analysis results for comparison. Your results may vary if your computing environment differs from that used for the analysis or if you change the random seeds used. Within the `Compare` folder:
   * `Sam_Figures` contains the final figures for comparison. Figures that appear in the manuscript have names starting with `FigFIGURENUMBER_` where FIGURENUMBER can be 2, 3a, 3b, 3c, 4, or 5. The figure in the graphical abstract is titled `GraphicalAbstract_Recommendations.pdf`.
   * `Ranking_Data` contains quantities computed in codes starting with `5_` and `6_`.
   * `polynomial/Ranking_Data` contains quantities computed in codes starting with `5_` and `6_` pertaining to the polynomial function.
  
*Issues? Email samantha.m.roth@dartmouth.edu*
