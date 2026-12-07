#' Extracts the panel name from organism section.
#' @keywords internal

get_panel <- function(org_block) {
  stringr::str_match(
    paste(org_block, collapse = " "),
    "Panel:\\s*([^ ]+)"
  )[,2]
}
