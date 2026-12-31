# Summarize metadata fields for reporting and quality control

Create a publication-ready summary table for selected metadata fields.
For each field, the summary reports the number of records, number of
non-missing values, proportion missing, number of unique (non-missing)
values, and the top-N most frequent values with counts.

## Usage

``` r
summarize_metadata(data, fields = NULL, top_n = 3)
```

## Arguments

- data:

  A data frame (or tibble) containing metadata records.

- fields:

  Character vector of column names to summarize. If `NULL` (default),
  all columns in `data` are summarized.

- top_n:

  Integer. Number of most frequent values to report per field. Defaults
  to 3. Must be \>= 0.

## Value

A data frame with one row per summarized field and the following
columns:

- field:

  Field name.

- n:

  Total number of rows in `data`.

- n_non_missing:

  Number of non-missing values (`!is.na`).

- prop_missing:

  Proportion missing in \[0, 1\], rounded to 3 decimals.

- n_unique:

  Number of unique non-missing values.

- top_values:

  Top values formatted as `"value (count); ..."`. `NA` if no non-missing
  values.

## Details

This helper is intended for quick dataset characterization (e.g.,
Methods, appendices, QC notes) after retrieving records with the
package.

## Examples

``` r
record <- search_finna("sibelius")
#> Warning: Default limit of 100 records is being used. Specify 'limit' argument for more records.
#> Total results found: 45781
#> Data fetching completed in 0.22 seconds.
overview <- summarize_metadata(
  record,
  fields = c("id", "Title","Author","Year", "Language", "Formats",
  "Subjects", "Library", "Series", "last_indexed"))
  overview
#>           field   n n_non_missing prop_missing n_unique
#> 1            id 100           100         0.00      100
#> 2         Title 100           100         0.00        3
#> 3        Author 100            99         0.01       49
#> 4          Year 100            97         0.03       40
#> 5      Language 100            86         0.14        7
#> 6       Formats 100           100         0.00       12
#> 7      Subjects 100            71         0.29       59
#> 8       Library 100           100         0.00       58
#> 9        Series 100            23         0.77       14
#> 10 last_indexed 100             0         1.00        0
#>                                                                                                                                                                                                                                                                                       top_values
#> 1                                                                                                                                                                                                                         abo.kortkat_044103 (1); abo.kortkat_051809 (1); abo.kortkat_099113 (1)
#> 2                                                                                                                                                                                                              Sibelius (95); SIBELIUS (4); Sibelius favourites : Sibelius conducts Sibelius (1)
#> 3                                                                                                                                                                                                                            Sibelius, Jean (15); Häyrynen, Antti (10); Lampila, Hannu-Ilari (7)
#> 4                                                                                                                                                                                                                                                                   1997 (9); 1948 (7); 1968 (5)
#> 5                                                                                                                                                                                                                                                                   fin (42); zxx (18); eng (12)
#> 6                                                                                                                                                                                                                            Kirja, Kirja (52); Äänite, CD (17); Lehti/Artikkeli, Artikkeli (10)
#> 7  Sibelius, Jean. (5); Sibelius, Jean; 1800-luku; 1900-luku; säveltäjät; taidemusiikki; historia; elämäkerrat; henkilöhistoria; biografier; kompositörer; konstmusik; SIBELIUS; Suomi; Finland (4); Sibelius, Jean; säveltäjät; 1800-luku; 1900-luku; taidemusiikki; henkilöhistoria; Suomi (3)
#> 8                                                                                                                                                                       Kansalliskirjasto, Arto (20); Anders-kirjastot, Kokkola (5); Åbo Akademin kirjasto, Digitoitu korttikatalogi (–1981) (5)
#> 9                                                                                                                                                                                                                                             CD-sivut (5); Plus CD-lehti (3); Plus CD-sivut (3)
#> 10                                                                                                                                                                                                                                                                                          <NA>
```
