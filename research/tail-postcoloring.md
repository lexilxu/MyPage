---
layout: page
title: Tail Postcoloring in Long-Run Variance Estimation of Time Series
permalink: /research/tail-postcoloring/
description: The paper, R package, and a worked example of long-run variance estimation for strongly correlated time series.
---

**Xu Liu** and [Kin Wai Chan](https://sites.google.com/site/kwchankeith/home). *Journal of the American Statistical Association* (2026).

[Journal article](https://doi.org/10.1080/01621459.2026.2676715) · [arXiv preprint](https://arxiv.org/abs/2605.15596)

## The idea

How precisely can we estimate the mean of a time series when observations many periods apart are still correlated? The long-run variance accounts for dependence at every lag. A kernel estimator gives progressively less weight to distant lags and, with a finite cutoff, drops the rest. Under persistent positive correlation, those terms can add up.

Tail postcoloring uses a working model for the autocovariances. We calculate how much of the model’s long-run variance the kernel retains, then use that fraction to rescale the estimate from the data. In the paper, we use this approach to estimate Monte Carlo standard errors and decide when a Markov chain has run long enough.

## A worked example

Consider an AR(1) process with coefficient 0.75 and innovation variance 1. Its long-run variance is exactly 16. Even if we know the autocovariances perfectly, a Bartlett kernel with bandwidth 8 gives only 9.83. Under this AR(1) model, the correction factor is therefore about 1.63. With observed data, we estimate the factor from the sample.

![Population Bartlett sums for an AR(1) series rise toward the true long-run variance of 16 as the bandwidth grows. At bandwidth 8 the sum is 9.83.]({{ '/assets/images/tail-postcoloring-bartlett.png' | relative_url }})

[Download the base R example]({{ '/research/tail-postcoloring.R' | relative_url }}). It simulates 400 observations and prints the uncorrected estimate, the tail-postcolored estimate, and the known population value side by side.

<details markdown="1">
<summary>View the base R code</summary>

```r
{% include_relative tail-postcoloring.R %}
```

</details>

## R package

[Download `postcoloring` (ZIP, v0.0.0.3)](https://drive.google.com/file/d/15DwPIjZtC3528k4LgYTudGt7GhS2gwDY/view?usp=sharing) · [Package manual (PDF)](https://drive.google.com/file/d/1A0eG4yXA8Ayy8GQy3n1AUzoYT9XMYJ4T/view?usp=sharing)

Download and unpack the ZIP. Install the package source in R with `install.packages(path, repos = NULL, type = "source")`, where `path` is the local path to the source tarball or the package directory containing `DESCRIPTION`. This example applies the package to the same simulated series with automatic bandwidth selection.

```r
set.seed(42)
x <- stats::arima.sim(model = list(ar = 0.75), n = 400)
postcoloring::lrv(x, q = 1, model = "ar1", bw = "arma11")
```

[Kin Wai Chan’s companion page](https://sites.google.com/site/kwchankeith/publications/tailpostcolor) includes a second example for an ARMA(1,1) process.
