#' @title Check Access to the Finna API
#'
#' @description
#' This function tests whether R can use the Finna API by sending one small search
#' request to `https://api.finna.fi/v1/search`. It returns `TRUE` only if the API
#' answers with status 200.
#'
#' @return
#' A logical value:
#' - `TRUE`: The API is accessible.
#' - `FALSE`: The API is not accessible.
#'
#' @importFrom httr status_code
#' @export
#' @md
#' @examples
#' \dontrun{
#'   # Check if the API is accessible
#'   access <- check_api_access()
#'   if (access) {
#'     message("Finna API is accessible")
#'   } else {
#'     message("Finna API is not accessible")
#'   }
#' }

check_api_access <- function() {
  # Use the same endpoint as search_finna(): a site can be up while the
  # search API is refusing requests (e.g. a 403 from bot protection).
  response <- tryCatch(
    httr::GET(
      "https://api.finna.fi/v1/search",
      query = list(lookfor = "sibelius", limit = 1),
      httr::timeout(15)
    ),
    error = function(e) NULL
  )

  !is.null(response) && httr::status_code(response) == 200
}
