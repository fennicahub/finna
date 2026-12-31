# Refining Finna Metadata

## Introduction

The `refine_metadata` function is designed to clean and standardize
metadata retrieved from the Finna API. This function enhances metadata
usability by:

- **Validating Required Fields:** Ensures the presence of specified
  metadata fields, returning `NULL` if any are missing.
- **Selecting Relevant Fields:** Allows users to specify which metadata
  fields to retain for streamlined analysis.
- **Handling Missing Values (Optional):** If `fill_na = TRUE`, missing
  values (`NA`) are replaced with placeholders.
- **Logging Missing Data (Optional):** If `verbose = TRUE`, prints a
  summary of missing values to assist in data quality assessment.

This preprocessing step ensures metadata consistency, improving its
reliability for subsequent analysis and visualization.

### Example Usage

``` r

library(finna)
library(ggplot2)

# Retrieve metadata from Finna API
sibelius_data <- search_finna("sibelius")

# Refine metadata and display missing data summary
refined_data <- refine_metadata(sibelius_data)
print(refined_data)
```

    ## # A tibble: 100 × 8
    ##    Title                   Author Year  Language Formats Subjects Library Series
    ##    <chr>                   <chr>  <chr> <chr>    <chr>   <chr>    <chr>   <chr> 
    ##  1 Sibelius favourites : … Sibel… 2001  NA       Äänite… NA       Lapin … NA    
    ##  2 Sibelius                Ringb… 1948  fin      Kirja,… Sibeliu… Eepos-… NA    
    ##  3 Sibelius                Gray,… 1931  eng      Kirja,… henkilö… Helka-… NA    
    ##  4 Sibelius                Tawas… 2015  fin      Kirja,… Sibeliu… Anders… NA    
    ##  5 Sibelius                Lampi… 2005  fin      Kirja,… säveltä… Helka-… NA    
    ##  6 Sibelius                Downe… 1945  fin      Kirja,… Sibeliu… Tamper… NA    
    ##  7 Sibelius                Häyry… 1996  fin      Kirja,… Sibeliu… Kansal… Levyt 
    ##  8 Sibelius                Häyry… 1996  fin      Kirja,… Sibeliu… Kansal… Plus …
    ##  9 Sibelius                Tawas… 1997  fin      Kirja,… Sibeliu… Kuopio… NA    
    ## 10 Sibelius                Ringb… 1948  swe      Kirja,… Sibeliu… Anders… NA    
    ## # ℹ 90 more rows

### Visualizing Metadata Distribution

The
[`top_plot()`](https://fennicahub.github.io/finna/reference/top_plot.md)
function can be used to visualize key metadata distributions, such as
author frequency and yearly publication distribution.

#### **Author Distribution Analysis**

``` r

# Retrieve and refine metadata
sibelius_data <- search_finna("sibelius")
refined_data <- refine_metadata(sibelius_data)

# Plot top 10 authors with frequency percentages
top_plot(refined_data$Author, field = "Author", ntop = 10, show.percentage = TRUE) +
    xlab("Author") +  
    ylab("Percentage")
```

![author_distribution](analyse_metadata_files/figure-html/unnamed-chunk-2-1.png)

#### **Yearly Publication Distribution**

``` r

library(finna)

# Retrieve and refine metadata
sibelius_data <- search_finna("sibelius")
refined_data <- refine_metadata(sibelius_data)

# Plot publication year distribution
top_plot(refined_data$Year, field = "Year", ntop = 10, show.percentage = TRUE) +
  xlab("Publication Year") +  
  ylab("percentage distribution of Publications")
```

![year_distribution](analyse_metadata_files/figure-html/unnamed-chunk-3-1.png)

This vignette demonstrates how
[`refine_metadata()`](https://fennicahub.github.io/finna/reference/refine_metadata.md)
improves metadata usability, facilitating effective analysis and
visualization using the
[`top_plot()`](https://fennicahub.github.io/finna/reference/top_plot.md)
function.
