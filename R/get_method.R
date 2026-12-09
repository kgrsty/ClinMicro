get_method <- function(org_block) {

  method_patterns <- c(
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