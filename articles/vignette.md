# Introduction to finna

## Introduction

[Finna](https://www.finna.fi/) is a Finnish national search service that
provides access to the collections of Finnish museums, libraries, and
archives. It is maintained by the National Library of Finland in
collaboration with other cultural and scientific institutions. Finna
allows users to search and explore a wide range of resources, including
books, images, maps, artifacts, and digital content from various
institutions across Finland.

This vignette provides an overview of how to use the finna package.

To make a simple search use the following code.

**N.B** In the search_finna() default limit of 100 records is being
used. Specify ‘limit’ argument for more records.

``` r

library(finna)
record <- search_finna("sibelius")
print(record)
```

    ## # A tibble: 100 × 10
    ##    id                Title Author Year  Language Formats Subjects Library Series
    ##    <chr>             <chr> <chr>  <chr> <chr>    <chr>   <chr>    <chr>   <chr> 
    ##  1 lapinkirjasto.15… Sibe… Sibel… 2001  NA       Äänite… NA       Lapin … NA    
    ##  2 eepos.136605      Sibe… Ringb… 1948  fin      Kirja,… Sibeliu… Eepos-… NA    
    ##  3 helka.9911600523… Sibe… Gray,… 1931  eng      Kirja,… henkilö… Helka-… NA    
    ##  4 anders.3541574a-… Sibe… Tawas… 2015  fin      Kirja,… Sibeliu… Anders… NA    
    ##  5 helka.9919372383… Sibe… Lampi… 2005  fin      Kirja,… säveltä… Helka-… NA    
    ##  6 tuni.99117204205… Sibe… Downe… 1945  fin      Kirja,… Sibeliu… Tamper… NA    
    ##  7 arto.012333376    Sibe… Häyry… 1996  fin      Kirja,… Sibeliu… Kansal… Levyt 
    ##  8 arto.012356281    Sibe… Häyry… 1996  fin      Kirja,… Sibeliu… Kansal… Plus …
    ##  9 kuopio.2770d81d-… Sibe… Tawas… 1997  fin      Kirja,… Sibeliu… Kuopio… NA    
    ## 10 anders.86ca2974-… Sibe… Ringb… 1948  swe      Kirja,… Sibeliu… Anders… NA    
    ## # ℹ 90 more rows
    ## # ℹ 1 more variable: last_indexed <chr>

### Searching as subject

``` r

library(finna)
record <- search_finna(query = '"orkesterimusiikki"', type = "Subject", lng = "en-gb")
print(record)
```

    ## # A tibble: 100 × 10
    ##    id            Title     Author Year  Language Formats Subjects Library Series
    ##    <chr>         <chr>     <chr>  <chr> <chr>    <chr>   <chr>    <chr>   <chr> 
    ##  1 fikka.1505988 Konsertt… Helsi… 1902  swe      Book m… orkeste… The Na… NA    
    ##  2 fikka.1505882 Konsertt… Helsi… 1921  fin      Book m… 1920-lu… The Na… NA    
    ##  3 fikka.1505979 Konsertt… Helsi… 1914  fin      Book m… 1910-lu… The Na… NA    
    ##  4 fikka.1505981 Konsertt… Helsi… 1914  fin      Book m… 1910-lu… The Na… NA    
    ##  5 fikka.1505983 Konsertt… Helsi… 1906  fin      Book m… 1900-19… The Na… NA    
    ##  6 fikka.1505990 Konsertt… Helsi… 1914  fin      Book m… 1910-lu… The Na… NA    
    ##  7 fikka.1506022 Konsertt… Helsi… 1916  fin      Book m… 1910-lu… The Na… NA    
    ##  8 fikka.1506026 Konsertt… NA     1904  fin      Book m… 1900-19… The Na… NA    
    ##  9 fikka.1505976 Konsertt… Helsi… 1913  fin      Book m… 1910-lu… The Na… NA    
    ## 10 fikka.1505977 Konsertt… Helsi… 1914  fin      Book m… 1910-lu… The Na… NA    
    ## # ℹ 90 more rows
    ## # ℹ 1 more variable: last_indexed <chr>

### Bulk search

I we need a bulk download we use `search_finna("sibelius", limit = Inf)`
where we add the term `limit = Inf`.

### Search phrase examples

``` r

library(finna)
phrase <- search_finna("bicycle")
print(phrase)
```

    ## # A tibble: 100 × 10
    ##    id                Title Author Year  Language Formats Subjects Library Series
    ##    <chr>             <chr> <chr>  <chr> <chr>    <chr>   <chr>    <chr>   <chr> 
    ##  1 turkuamk_finna.9… Bicy… De Si… 1981  eng      Kirja,… Italia.… Turun … NA    
    ##  2 kavi_kirjasto.34… Bicy… Barto… 1952  eng      Kirja,… kaunoki… Taide-… NA    
    ##  3 helmet.1928272    Bicy… Kalim… 2009  zxx      Äänite… 2000-lu… Helmet… NA    
    ##  4 piki.914540       Bicy… NA     2009  zxx      Äänite… NA       PIKI-k… NA    
    ##  5 vaari.565915      Bicy… Scios… 1983  eng      Kirja,… NA       Varast… NA    
    ##  6 eepos.2088987     Bicy… Gaddy… 1987  eng      Äänite… NA       Eepos-… NA    
    ##  7 jamk.99372411640… Bicy… Leagu… 1984  eng      Opinnä… Cycling… Jyväsk… NA    
    ##  8 lastu.234274      Bicy… Byrne… 2010  eng      Kirja,… Byrne, … Lastu-… NA    
    ##  9 vaari.565339      Bicy… NA     NA    eng      Kirja,… NA       Varast… NA    
    ## 10 fikka.5372420     Bicy… NA     2009  NA       Äänite… NA       Kansal… NA    
    ## # ℹ 90 more rows
    ## # ℹ 1 more variable: last_indexed <chr>

#### Search operators + and !-

In addition to the most common Boolean operators (AND, OR, NOT), Finna
uses the + and !- operators.

#### +

The + sign indicates that the search term must be found in every search
result.

For example, if you are looking for material that must feature economics
and which may also feature Keynes:

``` r

library(finna)
search_oper <- search_finna("+economics Keynes”)")
print(search_oper)
```

    ## # A tibble: 100 × 10
    ##    id                Title Author Year  Language Formats Subjects Library Series
    ##    <chr>             <chr> <chr>  <chr> <chr>    <chr>   <chr>    <chr>   <chr> 
    ##  1 uef.998588837059… Keyn… Lawso… 1985  eng      Kirja,… NA       Itä-Su… NA    
    ##  2 abo.991952734059… Keyn… Lawso… 1989  eng      Kirja,… NA       Åbo Ak… NA    
    ##  3 hanna.29001       The … Harri… 1947  eng      Kirja,… Keynes.… Svensk… NA    
    ##  4 fikka.567288      The … Harri… 1948  eng      Kirja,… Keynes,… Kansal… NA    
    ##  5 utu.991459665540… The … Harri… 1968  eng      Kirja,… NA       Turun … NA    
    ##  6 vaari.1080451     The … Harri… 1965  eng      Kirja,… NA       Varast… NA    
    ##  7 ekk.991689954006… The … Harri… 1949  eng      Kirja,… keynesi… Edusku… NA    
    ##  8 tuni.99329737420… The … Harri… 1950  eng      Kirja,… Keynes,… Tamper… NA    
    ##  9 vaari.113512      The … Harri… 1949  eng      Kirja,… NA       Varast… NA    
    ## 10 jamk.99362852690… Keyn… Kurok… 2013  eng      Kirja,… Keynes,… Jyväsk… Routl…
    ## # ℹ 90 more rows
    ## # ℹ 1 more variable: last_indexed <chr>

#### !-

The symbols !- remove any search results which feature the search term
following the operator !-.

For example, if you want to find material that feature the term
economics but not the term Keynes:

``` r

library(finna)
search_oper <- search_finna("economics !-Keynes”)")
print(search_oper)
```

    ## # A tibble: 100 × 10
    ##    id                Title Author Year  Language Formats Subjects Library Series
    ##    <chr>             <chr> <chr>  <chr> <chr>    <chr>   <chr>    <chr>   <chr> 
    ##  1 jykdok.2188062    Econ… Econo… 2020  eng      Kirja,… economi… Jyväsk… Publi…
    ##  2 jykdok.2189909    Econ… Econo… 2023  eng      Kirja,… public … Jyväsk… Publi…
    ##  3 jykdok.2190276    Econ… Econo… 2024  eng      Kirja,… public … Jyväsk… Publi…
    ##  4 jykdok.2190844    Econ… Econo… 2025  eng      Kirja,… public … Jyväsk… Publi…
    ##  5 jykdok.2191500    2018… Econo… 2017  eng      Kirja,… economi… Jyväsk… Minis…
    ##  6 jykdok.2347019    Econ… Econo… 2026  eng      Kirja,… economi… Jyväsk… Publi…
    ##  7 cute.9c026255-f3… The … HBS E… 2025  eng      Kirja,… generat… Kulttu… NA    
    ##  8 jykdok.2187751    Econ… Econo… 2019  eng      Kirja,… public … Jyväsk… Publi…
    ##  9 jykdok.2187830    Econ… Econo… 2020  eng      Kirja,… public … Jyväsk… Publi…
    ## 10 jykdok.2187909    Econ… Econo… 2020  eng      Kirja,… economi… Jyväsk… Publi…
    ## # ℹ 90 more rows
    ## # ℹ 1 more variable: last_indexed <chr>

##### NB! The !- operator cannot be used in single-word searches.

For example, the following search will yield no results:

``` r

library(finna)
search_oper <- search_finna("!-economics”)")
print(search_oper)
```

    ## # A tibble: 100 × 10
    ##    id            Title     Author Year  Language Formats Subjects Library Series
    ##    <chr>         <chr>     <chr>  <chr> <chr>    <chr>   <chr>    <chr>   <chr> 
    ##  1 3amk.116997   Terminol… Sanas… 2006  fin      Kirja,… Termino… 3AMK-k… TSK, …
    ##  2 3amk.136776   Kirjasto… Suome… 2011  fin      Kirja,… kirjast… 3AMK-k… NA    
    ##  3 3amk.292496   Koti- ja… Koti-… 2013  fin      Kirja,… Leisure… 3AMK-k… Sosia…
    ##  4 3amk.91452    Kybertur… Olin,… 2018  fin      Kirja,… kybertu… 3AMK-k… Sanas…
    ##  5 3amk.39381    Teknolog… Markk… 2003  fin      Kirja,… teknolo… 3AMK-k… Edusk…
    ##  6 3amk.55142    Työsuoje… Sanas… 2006  fin      Kirja,… Diction… 3AMK-k… TSK, …
    ##  7 jykdok.884085 Hyvä tie… Karja… 2002  fin      Kirja,… ethics;… Jyväsk… NA    
    ##  8 3amk.66893    Mahdolli… Holma… 2008  fin      Kirja,… Turun a… 3AMK-k… Turun…
    ##  9 3amk.70767    Kaupunki… Laine… 2009  fin      Kirja,… kaupunk… 3AMK-k… Tutki…
    ## 10 diana.96117   Suomalai… Helak… 2011  fin      Kirja,… terveys… Diakon… Rapor…
    ## # ℹ 90 more rows
    ## # ℹ 1 more variable: last_indexed <chr>

#### Fine-tuning your search

##### Fuzzy search

Fuzzy search will also yield results that feature words which are
similar to your search term.

The search operator ~ will perform a fuzzy search when it is used as the
final character of a single-word search.

For example, a fuzzy search with the word roam will also return results
with the words foam and roams.

``` r

fuzzy_search <- search_finna("roam~")
print(fuzzy_search)
```

    ## NULL

##### Proximity search

Proximity searches look for material in which the search terms are
within a specified distance, but not necessarily one after the other.

``` r

fuzzy_search <- search_finna("economics Keynes~10")
print(fuzzy_search)
```

    ## # A tibble: 100 × 10
    ##    id                Title Author Year  Language Formats Subjects Library Series
    ##    <chr>             <chr> <chr>  <chr> <chr>    <chr>   <chr>    <chr>   <chr> 
    ##  1 abo.991952734059… Keyn… Lawso… 1989  eng      Kirja,… NA       Åbo Ak… NA    
    ##  2 uef.998588837059… Keyn… Lawso… 1985  eng      Kirja,… NA       Itä-Su… NA    
    ##  3 jamk.99362852690… Keyn… Kurok… 2013  eng      Kirja,… Keynes,… Jyväsk… Routl…
    ##  4 vaari.1130778     Keyn… Gilbe… 1982  eng      Kirja,… Keynesi… Varast… NA    
    ##  5 ekk.993218740062… On K… Leijo… 1968  eng      Kirja,… Keynes,… Edusku… NA    
    ##  6 helmet.1199524    KEYN… CODDI… 1983  eng      Kirja,… NA       Helmet… NA    
    ##  7 vaari.2696406     The … Johns… 1978  eng      Kirja,… Keynes,… Varast… NA    
    ##  8 uef.998437037059… The … Johns… 1978  eng      Kirja,… NA       Itä-Su… NA    
    ##  9 helka.9916561935… The … Johns… 1978  eng      Kirja,… Keynes,… Helka-… NA    
    ## 10 uef.994288883705… John… David… 2007  eng      Kirja,… Keynes,… Itä-Su… Great…
    ## # ℹ 90 more rows
    ## # ℹ 1 more variable: last_indexed <chr>

### Advanced search: to see available online

``` r

record <- search_finna("sibelius", filters = c("free_online_boolean:1"))
print(record)
```

    ## # A tibble: 100 × 10
    ##    id                Title Author Year  Language Formats Subjects Library Series
    ##    <chr>             <chr> <chr>  <chr> <chr>    <chr>   <chr>    <chr>   <chr> 
    ##  1 av-arkki.dc.4839  Sibe… Pieti… 2015  NA       Taidet… experim… AV-ark… NA    
    ##  2 lahdenmuseo.lkm-… Sibe… Favén… NA    NA       Taidet… kaljuus… Lahden… NA    
    ##  3 sibelius.DF70D25… Evel… NA     1875  NA       Kuva, … NA       Sibeli… NA    
    ##  4 jarvenpaantaidem… Aino… Eero … NA    NA       Taidet… maalaus… Järven… NA    
    ##  5 visavuori.pju-49… SIBE… NA     1962  NA       Taidet… NA       Valkea… NA    
    ##  6 heinolanmuseo.hk… Jean… NA     1957  NA       Esine   veistok… Heinol… NA    
    ##  7 hkm.3a4425aa-28b… Sibe… Kalti… 2023  NA       Kuva, … veistok… Helsin… NA    
    ##  8 kavi.elonet_elok… Jean… Holge… 1945  fin      Video,… baletti… Taide-… NA    
    ##  9 loviisakm.5cae48… Pehr… NA     NA    NA       Kuva, … muotoku… Loviis… NA    
    ## 10 museovirasto.236… Jean… Helan… 1935  NA       Kuva, … miesten… Museov… NA    
    ## # ℹ 90 more rows
    ## # ℹ 1 more variable: last_indexed <chr>

#### search image

For specific collection of images from specific organisation we can
search metadata for example: We take an image from organisation:
“Military Museum” and choose search key to be “Laatokka”.
(<https://www.finna.fi/Search/Results?lookfor=laatokka&type=AllFields&filter%5B%5D=%7Ebuilding%3A%220%2FSA-kuva%2F%22&limit=20&sort=relevance>)

``` r

record <- search_finna("laatokka",filters = c('~building:"0/SA-kuva/"'))
print(record)
```

    ## # A tibble: 100 × 10
    ##    id                Title Author Year  Language Formats Subjects Library Series
    ##    <chr>             <chr> <chr>  <chr> <chr>    <chr>   <chr>    <chr>   <chr> 
    ##  1 sa-kuva.sa-kuva/… Laat… Sot. … 1944  NA       Kuva, … Haapani… Sotamu… NA    
    ##  2 sa-kuva.sa-kuva/… Hote… Manni… 1941  NA       Kuva, … Sortava… Sotamu… NA    
    ##  3 sa-kuva.sa-kuva/… Hote… Manni… 1941  NA       Kuva, … Sortava… Sotamu… NA    
    ##  4 sa-kuva.sa-kuva/… Laat… Sot. … 1942  NA       Kuva, … Lahdenp… Sotamu… NA    
    ##  5 sa-kuva.sa-kuva/… Aava… Saul … 1942  NA       Kuva, … Kurkini… Sotamu… NA    
    ##  6 sa-kuva.sa-kuva/… Taip… Sot. … 1941  NA       Kuva, … Taipale  Sotamu… NA    
    ##  7 sa-kuva.sa-kuva/… Erik… Tunte… 1944  NA       Kuva, … Laatokka Sotamu… NA    
    ##  8 sa-kuva.sa-kuva/… Jouk… Kersa… 1944  NA       Kuva, … Uusikyl… Sotamu… NA    
    ##  9 sa-kuva.sa-kuva/… Hels… Saul … 1942  NA       Kuva, … Heinäse… Sotamu… NA    
    ## 10 sa-kuva.sa-kuva/… Fiat… Hanho… 1941  NA       Kuva, … Lunkula… Sotamu… NA    
    ## # ℹ 90 more rows
    ## # ℹ 1 more variable: last_indexed <chr>

Similarly, we can do the same for specific search keysas follows:

``` r

record <- search_finna("sibelius", filters = c('~media_type_str_mv:"0/image/"'))
print(record)
```

    ## # A tibble: 100 × 10
    ##    id                Title Author Year  Language Formats Subjects Library Series
    ##    <chr>             <chr> <chr>  <chr> <chr>    <chr>   <chr>    <chr>   <chr> 
    ##  1 abo.kortkat_1648… Sibe… Tawas… 1968  NA       Kirja,… NA       Åbo Ak… NA    
    ##  2 abo.kortkat_0441… Sibe… Ottaw… 1968  NA       Kirja,… NA       Åbo Ak… NA    
    ##  3 abo.kortkat_0518… Sibe… Picke… NA    NA       Kirja,… NA       Åbo Ak… NA    
    ##  4 abo.kortkat_0991… Sibe… Schou… 1949  NA       Kirja,… NA       Åbo Ak… NA    
    ##  5 av-arkki.dc.4839  Sibe… Pieti… 2015  NA       Taidet… experim… AV-ark… NA    
    ##  6 lahdenmuseo.lkm-… Sibe… Favén… NA    NA       Taidet… kaljuus… Lahden… NA    
    ##  7 abo.kortkat_1535… Sibe… Sugan… 1967  NA       Kirja,… NA       Åbo Ak… NA    
    ##  8 abo.kortkat_0872… Sibe… Ringb… 1948  NA       Kirja,… NA       Åbo Ak… NA    
    ##  9 sibelius.DF70D25… Evel… NA     1875  NA       Kuva, … NA       Sibeli… NA    
    ## 10 jarvenpaantaidem… Aino… Eero … NA    NA       Taidet… maalaus… Järven… NA    
    ## # ℹ 90 more rows
    ## # ℹ 1 more variable: last_indexed <chr>

#### Audio book

``` r

record <- search_finna("sibelius", filters = c('~format:"1/Book/AudioBook/"'))
print(record)
```

    ## # A tibble: 100 × 10
    ##    id                Title Author Year  Language Formats Subjects Library Series
    ##    <chr>             <chr> <chr>  <chr> <chr>    <chr>   <chr>    <chr>   <chr> 
    ##  1 kuopio.fec0ae5f-… Aino… Kontt… 2019  fin      Kirja,… Sibeliu… Kuopio… NA    
    ##  2 anders.03b053ec-… Aino… Kontt… 2019  fin      Kirja,… Sibeliu… Anders… NA    
    ##  3 lastu.1707418     Aino… Kontt… 2020  fin      Kirja,… Sibeliu… Lastu-… NA    
    ##  4 rutakko.d8834d11… Aino… Kontt… 2019  fin      Kirja,… Sibeliu… Rutakk… NA    
    ##  5 eepos.2627672     Aino… Kontt… 2019  fin      Kirja,… Sibeliu… Eepos-… NA    
    ##  6 tiekko.901913     The … Sibel… 1994  zxx      Kirja,… NA       Joki-k… NA    
    ##  7 lapinkirjasto.80… Sibe… Matti… 1995  NA       Kirja,… Illalle… Lapin … NA    
    ##  8 jykdok.2299226    Aino… Kirve… 2020  fin      Kirja,… kirjeen… Jyväsk… NA    
    ##  9 ratamo.458604     Aino… Kirve… 2011  fin      Kirja,… NA       Ratamo… NA    
    ## 10 siilinjarvi.2337… Aino… Kirve… 2015  fin      Kirja,… NA       Siilin… NA    
    ## # ℹ 90 more rows
    ## # ℹ 1 more variable: last_indexed <chr>

#### Year of manufacture

``` r

record <- search_finna("sibelius", filters = c('search_daterange_mv:"overlap|[-5000 TO 5000]"'))
print(record)
```

    ## # A tibble: 100 × 10
    ##    id                Title Author Year  Language Formats Subjects Library Series
    ##    <chr>             <chr> <chr>  <chr> <chr>    <chr>   <chr>    <chr>   <chr> 
    ##  1 lapinkirjasto.15… Sibe… Sibel… 2001  NA       Äänite… NA       Lapin … NA    
    ##  2 eepos.136605      Sibe… Ringb… 1948  fin      Kirja,… Sibeliu… Eepos-… NA    
    ##  3 helka.9911600523… Sibe… Gray,… 1931  eng      Kirja,… henkilö… Helka-… NA    
    ##  4 anders.3541574a-… Sibe… Tawas… 2015  fin      Kirja,… Sibeliu… Anders… NA    
    ##  5 helka.9919372383… Sibe… Lampi… 2005  fin      Kirja,… säveltä… Helka-… NA    
    ##  6 tuni.99117204205… Sibe… Downe… 1945  fin      Kirja,… Sibeliu… Tamper… NA    
    ##  7 arto.012333376    Sibe… Häyry… 1996  fin      Kirja,… Sibeliu… Kansal… Levyt 
    ##  8 arto.012356281    Sibe… Häyry… 1996  fin      Kirja,… Sibeliu… Kansal… Plus …
    ##  9 kuopio.2770d81d-… Sibe… Tawas… 1997  fin      Kirja,… Sibeliu… Kuopio… NA    
    ## 10 anders.86ca2974-… Sibe… Ringb… 1948  swe      Kirja,… Sibeliu… Anders… NA    
    ## # ℹ 90 more rows
    ## # ℹ 1 more variable: last_indexed <chr>

#### Search using Geofilter syntax (Geographical region)

``` r

record <- search_finna("trump", filters = c('{!geofilt sfield=location_geo pt=61.663987171517796,24.17263895273209 d=212.53603751769646}'))
print(record)
```

    ## # A tibble: 100 × 10
    ##    id                Title Author Year  Language Formats Subjects Library Series
    ##    <chr>             <chr> <chr>  <chr> <chr>    <chr>   <chr>    <chr>   <chr> 
    ##  1 lahdenmuseo.lkm-… Trump Welp … 2017  NA       Taidet… opportu… Lahden… NA    
    ##  2 museovirasto.1E1… naam… NA     NA    NA       Esine   naamiai… Suomen… NA    
    ##  3 3amk.324294       Peto… Hardi… 2027  fin      Kirja,… Putin, … 3AMK-k… NA    
    ##  4 museovirasto.810… Hels… Hoppa… 2018  NA       Kuva, … Helsink… Museov… NA    
    ##  5 museovirasto.B22… Hels… Häkki… 2018  NA       Kuva, … Helsink… Museov… NA    
    ##  6 museovirasto.DC1… Hels… Häkki… 2018  NA       Kuva, … Helsink… Museov… NA    
    ##  7 museovirasto.276… Hels… Häkki… 2018  NA       Kuva, … Helsink… Museov… NA    
    ##  8 museovirasto.B25… Hels… Hoppa… 2018  NA       Kuva, … Helsink… Museov… NA    
    ##  9 museovirasto.B59… Hels… Hoppa… 2018  NA       Kuva, … Helsink… Museov… NA    
    ## 10 museovirasto.DBF… Hels… Hoppa… 2018  NA       Kuva, … Helsink… Museov… NA    
    ## # ℹ 90 more rows
    ## # ℹ 1 more variable: last_indexed <chr>

#### geofilter ouside of finland

``` r

record <- search_finna("trump", filters = c('{!geofilt sfield=location_geo pt=39.3130504637139,-76.33021295070648 d=281.83790818401854}'))
print(record)
```

    ## # A tibble: 5 × 10
    ##   id    Title Author Year  Language Formats Subjects Library Series last_indexed
    ##   <chr> <chr> <chr>  <chr> <chr>    <chr>   <chr>    <chr>   <chr>  <chr>       
    ## 1 helm… The … Mahle… 2026  eng      Kirja,… 1980-lu… Helmet… NA     NA          
    ## 2 outi… The … Mahle… 2025  eng      Kirja,… 1980-lu… OUTI-k… NA     NA          
    ## 3 piki… A fo… Bunch… 2019  eng      Kirja,… Nationa… PIKI-k… NA     NA          
    ## 4 ande… Det … Rushd… 2018  swe      Kirja,… Golden,… Anders… NA     NA          
    ## 5 ande… Swee… Simol… 2018  fin      Kirja,… Simola,… Anders… NA     NA

#### Narrowing the search

When narrowing search you can use codes as a combination as follows

``` r

record <- search_finna("trump", filters = c('{!geofilt sfield=location_geo pt=61.663987171517796,24.17263895273209 d=212.53603751769646},author_facet:"Häkkinen,Hannu"'))
print(record)
```

    ## # A tibble: 100 × 10
    ##    id                Title Author Year  Language Formats Subjects Library Series
    ##    <chr>             <chr> <chr>  <chr> <chr>    <chr>   <chr>    <chr>   <chr> 
    ##  1 lahdenmuseo.lkm-… Trump Welp … 2017  NA       Taidet… opportu… Lahden… NA    
    ##  2 museovirasto.1E1… naam… NA     NA    NA       Esine   naamiai… Suomen… NA    
    ##  3 3amk.324294       Peto… Hardi… 2027  fin      Kirja,… Putin, … 3AMK-k… NA    
    ##  4 museovirasto.810… Hels… Hoppa… 2018  NA       Kuva, … Helsink… Museov… NA    
    ##  5 museovirasto.B22… Hels… Häkki… 2018  NA       Kuva, … Helsink… Museov… NA    
    ##  6 museovirasto.DC1… Hels… Häkki… 2018  NA       Kuva, … Helsink… Museov… NA    
    ##  7 museovirasto.276… Hels… Häkki… 2018  NA       Kuva, … Helsink… Museov… NA    
    ##  8 museovirasto.B25… Hels… Hoppa… 2018  NA       Kuva, … Helsink… Museov… NA    
    ##  9 museovirasto.B59… Hels… Hoppa… 2018  NA       Kuva, … Helsink… Museov… NA    
    ## 10 museovirasto.DBF… Hels… Hoppa… 2018  NA       Kuva, … Helsink… Museov… NA    
    ## # ℹ 90 more rows
    ## # ℹ 1 more variable: last_indexed <chr>

#### specific search

``` r

record <- search_finna("era:'2010-luku'", filters = c('building:"0/3AMK/"'))
```

#### search without removing duplication

In order to search data without removing duplication example.

``` r

record <- search_finna('era:"2010-luku"', filters = c('~building:"0/3AMK/"', 'finna.deduplication:"1"'))
print(record)
```

    ## # A tibble: 100 × 10
    ##    id          Title       Author Year  Language Formats Subjects Library Series
    ##    <chr>       <chr>       <chr>  <chr> <chr>    <chr>   <chr>    <chr>   <chr> 
    ##  1 3amk.293263 Sukupolvie… Hämäl… 2021  fin      Kirja,… 2010-lu… 3AMK-k… Väest…
    ##  2 3amk.134144 Tervetuloa… Sjöbl… 2013  fin      Kirja,… opiskel… 3AMK-k… Siirt…
    ##  3 3amk.85597  Hyvinvoint… Taimi… 2015  fin      Kirja,… 2010-lu… 3AMK-k… Rapor…
    ##  4 3amk.264122 Moniulotte… Hämee… 2014  fin      Kirja,… 2010-lu… 3AMK-k… Ethno…
    ##  5 3amk.88454  Yksinäiste… Saari… 2016  fin      Kirja,… 2010-lu… 3AMK-k… NA    
    ##  6 3amk.132507 Toimeentul… Kuiva… 2013  fin      Kirja,… 2010-lu… 3AMK-k… Rapor…
    ##  7 3amk.123287 Hyvinvoinn… Kanga… 2010  fin      Kirja,… Public … 3AMK-k… NA    
    ##  8 3amk.284506 Virkamiesv… Murto… 2014  fin      Kirja,… 1980-lu… 3AMK-k… NA    
    ##  9 3amk.291790 Medioitunu… Reuna… 2021  fin      Kirja,… 2010-lu… 3AMK-k… NA    
    ## 10 3amk.298602 Hidasta ka… Kivij… 2022  fin      Kirja,… 2000-lu… 3AMK-k… Julka…
    ## # ℹ 90 more rows
    ## # ℹ 1 more variable: last_indexed <chr>

We can confirm this as follows by checking the count

``` r

record <- search_finna('era:"2010-luku"', filters = c('~building:"0/3AMK/"', 'finna.deduplication:"1"'))
result_count <- attr(record, "result_count")
print(result_count)
```

    ## [1] 1027

Removing duplication can be done as follows

``` r

record <- search_finna('era:"2010-luku"', filters = c('~building:"0/3AMK/"', 'finna.deduplication:"0"'))
print(record)
```

    ## # A tibble: 100 × 10
    ##    id          Title       Author Year  Language Formats Subjects Library Series
    ##    <chr>       <chr>       <chr>  <chr> <chr>    <chr>   <chr>    <chr>   <chr> 
    ##  1 3amk.293263 Sukupolvie… Hämäl… 2021  fin      Kirja,… 2010-lu… 3AMK-k… Väest…
    ##  2 3amk.85597  Hyvinvoint… Taimi… 2015  fin      Kirja,… 2010-lu… 3AMK-k… Rapor…
    ##  3 3amk.132507 Toimeentul… Kuiva… 2013  fin      Kirja,… 2010-lu… 3AMK-k… Rapor…
    ##  4 3amk.288732 Muuttoliik… Marti… 2020  fin      Kirja,… 1800-lu… 3AMK-k… Julka…
    ##  5 3amk.291790 Medioitunu… Reuna… 2021  fin      Kirja,… 2010-lu… 3AMK-k… NA    
    ##  6 3amk.292443 Muuttoliik… Bäckm… 2020  fin      Kirja,… 1800-lu… 3AMK-k… Julka…
    ##  7 3amk.298602 Hidasta ka… Kivij… 2022  fin      Kirja,… 2000-lu… 3AMK-k… Julka…
    ##  8 3amk.267454 Nuorten pä… Raita… 2016  fin      Kirja,… 1995-20… 3AMK-k… Rapor…
    ##  9 3amk.284506 Virkamiesv… Murto… 2014  fin      Kirja,… 1980-lu… 3AMK-k… NA    
    ## 10 3amk.302201 Kansanperi… Koski… 2023  fin      Kirja,… 2000-lu… 3AMK-k… Tieto…
    ## # ℹ 90 more rows
    ## # ℹ 1 more variable: last_indexed <chr>

To confirm this we can check the count

``` r

record <- search_finna('era:"2010-luku"', filters = c('~building:"0/3AMK/"', 'finna.deduplication:"0"'))
result_count <- attr(record, "result_count")
print(result_count)
```

    ## [1] 740

## Search Finna with multiple filters

To find scholarly journals and digital repository materials regarding
music

``` r

results <- search_finna(
  query = "musiikki OR taide OR tanssi OR teatteri",
  filters = c(
    '~hierarchy_parent_title:"Institutional Repository"',
    '~format_ext_str_mv:"1/Thesis/Gradu/"',
    '~format_ext_str_mv:"1/Thesis/Masters/"',
    '~format_ext_str_mv:"1/Thesis/MastersPolytechnic/"',
    '~format_ext_str_mv:"1/Thesis/Thesis/"',
    '~format_ext_str_mv:"1/Thesis/Licentiate/"',
    '~format_ext_str_mv:"0/OtherText/"',
    '~format_ext_str_mv:"0/Journal/"',
    '~format_ext_str_mv:"0/Book/"',
    'free_online_boolean:"1"'
  ),
  type = "AllFields",
  lng = "en-gb",
  prettyPrint = TRUE
)

# Print the results
print(results)
```

    ## # A tibble: 100 × 10
    ##    id                Title Author Year  Language Formats Subjects Library Series
    ##    <chr>             <chr> <chr>  <chr> <chr>    <chr>   <chr>    <chr>   <chr> 
    ##  1 journalfi.articl… "Tan… Huota… 2011  fin      Journa… Johtaju… Journa… Näkök…
    ##  2 theseus_oamk.111… "Tan… Hoppu… 2019  fin      Journa… tanssi   Oulu U… NA    
    ##  3 theseus_oamk.111… "Tea… Kaupp… 2021  fin      Journa… tanssi;… Oulu U… NA    
    ##  4 theseus_tuamk.11… "Mus… Suoma… 2017  fin      Thesis… Kulttuu… Turku … NA    
    ##  5 valto.11111_4608  "Tea… Hakal… 2002  fin      Text, … opetusm… Instit… NA    
    ##  6 gmc.10047         "Kuu… Veint… 2002  fin      Thesis… maahanm… Global… NA    
    ##  7 theseus_oamk.111… "Tan… Vuorj… 2025  fin      Journa… tanssi;… Oulu U… Diak …
    ##  8 oulurepo.11111_6… "Pää… Foste… 2026  fin      Text, … taito- … Univer… Resea…
    ##  9 theseus_oamk.111… "Tan… Hakos… 2025  fin      Book m… harjoit… Oulu U… Oamk …
    ## 10 theseus_tuamk.11… "\"S… Niemi… 2019  fin      Thesis… sovelta… Turku … NA    
    ## # ℹ 90 more rows
    ## # ℹ 1 more variable: last_indexed <chr>
