#' Organism Columns
#' @details Reads a report file and returns muliple organisms in their own columns
#' Defines the standard column structure used for organism-level output tables.
#' @export
#' @param file Path to report text or cleaned report.

org_cols <- function(file) {

  pages <- readLines(file)

  culture_blocks <- split_culture_reports(pages)

  orgs2 <- purrr::map_dfr(
    culture_blocks,
    function(block) {

      meta <- get_culture_info(block)

      orgs <- extract_organisms(block)

      out <- tibble::tibble(
        Accession = meta$Accession,
        MRN = meta$MRN
      )

      for (i in seq_along(orgs)) {
        out[[paste0("org", i)]] <- orgs[i]
      }

      out
    }
  )

  orgs2
}
