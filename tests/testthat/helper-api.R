# Used by the tests that need the live Finna API.
#
# - Skips the test when the API cannot be used, for example offline or when
#   Finna's bot protection blocks the machine (403), as on GitHub Actions.
# - Waits a minute between live tests, because Finna only allows a limited
#   number of requests per minute (429).
api_state <- new.env()

finna_is_available <- function() {
  response <- tryCatch(
    httr::GET(
      "https://api.finna.fi/v1/search",
      query = list(lookfor = "sibelius", limit = 1),
      httr::timeout(15)
    ),
    error = function(e) NULL
  )
  api_state$rate_limited <- !is.null(response) && httr::status_code(response) == 429
  !is.null(response) && httr::status_code(response) %in% c(200, 429)
}

skip_if_no_finna <- function(wait = 61) {
  first_test <- is.null(api_state$ok)
  if (first_test) {
    api_state$ok <- finna_is_available()
  }
  testthat::skip_if_not(api_state$ok, "Finna API not accessible")

  if (!first_test || api_state$rate_limited) {
    message("Waiting ", wait, " seconds because of Finna's rate limit...")
    Sys.sleep(wait)
  }
}
