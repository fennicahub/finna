# Finna Index Search with Total Limit Option

This function retrieves records from the Finna index with an option to
limit the total number of records returned. The function paginates
through the results, fetching records until the specified total limit is
reached.

## Usage

``` r
search_finna(
  query = NULL,
  type = "AllFields",
  fields = NULL,
  filters = NULL,
  facets = NULL,
  facetFilters = NULL,
  sort = "relevance,id asc",
  limit = 100,
  lng = "fi",
  prettyPrint = FALSE
)
```

## Arguments

- query:

  description

- type:

  A string specifying the type of search. Options include "AllFields",
  "Title", "Author", "Subject". Defaults to "AllFields".

- fields:

  A vector of fields to be returned in the search results. Defaults to
  NULL, which returns a standard set of fields.

- filters:

  A vector of filter queries to refine the search. Defaults to NULL.

- facets:

  A vector specifying which facets to return in the results. Defaults to
  NULL.

- facetFilters:

  A vector of regular expressions to filter facets. Defaults to NULL.

- sort:

  A string defining the sort order of the results. Options include:

  - "relevance,id asc" (default)

  - "main_date_str desc" (Year, newest first)

  - "main_date_str asc" (Year, oldest first)

  - "last_indexed desc" (Last modified)

  - "first_indexed desc" (Last added)

  - "callnumber,id asc" (Classmark)

  - "author,id asc" (Author)

  - "title,id asc" (Title)

- limit:

  An integer specifying the total number of records to return across
  multiple pages.

- lng:

  A string for the language of returned translated strings. Options are
  "fi" - Finnish, "en-gb" - English, "sv" - Swedish, "se" - Sami.
  Defaults to "fi" - Finnish.

- prettyPrint:

  A logical value indicating whether to pretty-print the JSON response.
  Useful for debugging. Defaults to FALSE.

## Value

A tibble containing the search results with relevant fields extracted
and provenance information.

## Examples

``` r
search_results <- search_finna("sibelius", sort = "main_date_str desc", limit = 100)
#> Warning: Default limit of 100 records is being used. Specify 'limit' argument for more records.
#> Total results found: 45781
#> Data fetching completed in 0.56 seconds.
print(search_results)
#> # A tibble: 100 × 10
#>    id           Title      Author Year  Language Formats Subjects Library Series
#>    <chr>        <chr>      <chr>  <chr> <chr>    <chr>   <chr>    <chr>   <chr> 
#>  1 slsbib.24153 Bonniers … NA     9999  swe      Kirja,… littera… Svensk… Bonni…
#>  2 slsbib.24834 Nordisk t… NA     9999  nor      Kirja,… Norden;… Svensk… Nordi…
#>  3 slsbib.32723 Varför är… Sibel… 9999  swe      Kirja,… NA       Svensk… NA    
#>  4 slsbib.32724 Den först… Sibel… 9999  swe      Kirja,… NA       Svensk… NA    
#>  5 slsbib.32725 Men min f… Sibel… 9999  swe      Kirja,… NA       Svensk… NA    
#>  6 slsbib.32726 Norden     Sibel… 9999  swe      Kirja,… NA       Svensk… NA    
#>  7 slsbib.32727 Våren fly… Sibel… 9999  swe      Kirja,… NA       Svensk… NA    
#>  8 slsbib.32728 Sen har j… Sibel… 9999  swe      Kirja,… NA       Svensk… NA    
#>  9 slsbib.32756 Svartsjuk… Sibel… 9999  swe      Kirja,… NA       Svensk… NA    
#> 10 slsbib.32757 Flickan k… Sibel… 9999  swe      Kirja,… NA       Svensk… NA    
#> # ℹ 90 more rows
#> # ℹ 1 more variable: last_indexed <chr>
```
