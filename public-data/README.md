# An identical curve in two columns

[Read Gait Analysis in R](https://cttir.github.io/gait-analysis-in-r/) · [R script](analysis.R) · [Results](results.csv)

The gait data in R contain 20 instants in the gait cycle, 39 columns and two angles. The measurements in columns 19 and 26 agree at every instant for both joints. What changes if we give that curve one vote rather than two?

![An identical curve in two columns](comparison.png)

| Joint | Maximum | CyclePercent |
| --- | --- | --- |
| Hip Angle | 0.31579 | 72.5 |
| Knee Angle | 0.21255 | 37.5 |

The loops follow the mean hip and knee angles in acquisition order. Each thin line represents one recorded trajectory. The second panel plots the mean with all columns minus the mean after removing column 26. The largest displacement of the mean can occur well away from its peak. A comparison of the two peak angles alone can miss that displacement.

The example follows the duplication reported in the R documentation. Identical measurements alone would rarely justify merging people in a new dataset. Check the original identifiers and retain both calculations until the discrepancy has been resolved.

## Repeat the calculation

Open the public-data directory of a [local copy](https://github.com/CTTIR/gait-analysis-in-r/archive/refs/heads/main.zip) of this book in R. Use R 4.6 or later. The script writes the figure and the unrounded results in the working directory. Keep a copy of the session information when comparing versions.

```r
source("analysis.R")
sessionInfo()
```

## Data and methods

- [gait](https://stat.ethz.ch/R-manual/R-devel/library/datasets/html/gait.html) · Motion Analysis Laboratory, Children’s Hospital, San Diego. R distribution with named dimensions, following the fda package of J. Ramsay.
- Olshen, Biden, Wyatt and Sutherland (1989), [Gait Analysis and the Bootstrap](https://doi.org/10.1214/aos/1176347372). Ramsay and Silverman (2005), Functional Data Analysis, p. 8.
- [R Core Team](https://www.R-project.org/). R 4.6.2. See also the references in the linked data documentation.
