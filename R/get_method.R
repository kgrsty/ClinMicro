#' Extracts susceptibility method from an organism block.
#'
#' Searches an organism section for known susceptibility testing
#' methods (e.g. ETEST, CARBA, KB-Check) and returns the method
#' name used in the report.
#'
#' @param org_block Character vector containing one organism section
#'   from a microbiology report.
#'
#' @return A character string containing the detected method, or
#'   `NA_character_` if no recognized method is found.
#'
#' @keywords internal


get_method <- function(org_block) {

  method_patterns <- c(
    "MIC"                          = "MIC",
    "KB"                           = "KB",
    "E Test Dilution"              = "ETEST",
    "E-test Dilution for ET-check" = "ET-check",
    "CARBA 5 Result"               = "CARBA",
    "KB-Check"                     = "KB-Check",
    "MIC#2"                        = "MIC#2",
    "ETEST#2"                      = "ETEST#2",
    "KB#2"                         = "KB#2"
  )

  for (pattern in names(method_patterns)) {
    if (any(grepl(pattern, org_block))) {
      return(method_patterns[[pattern]])
    }
  }

  NA_character_
}

