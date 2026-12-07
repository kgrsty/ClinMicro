#' parse organism blocks
#' @details creates a dataframe (tibble) with one row per organism found in a culture report.
#' @export
#' @param block Character vector containing a single organism section.

parse_org <- function(block) {

  meta <- get_culture_info(block)

  orgs <- extract_organisms(block)

  tibble::tibble(
    Accession = meta$Accession,
    MRN = meta$MRN,
    Organism = orgs
  )
}