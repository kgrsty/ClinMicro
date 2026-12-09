#' Extracts the panel name from an organism section.
#'
#' @param org_block Character vector containing one organism section
#'   from a microbiology report.
#'
#' @return Character string containing the panel name, or `NA`
#'   if no panel is found.
#'
#' @keywords internal

get_panel <- function(org_block) {
  stringr::str_match(
    paste(org_block, collapse = " "),
    "Panel:\\s*([^ ]+)"
  )[,2]
}


