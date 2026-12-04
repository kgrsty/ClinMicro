#' Extracts all susceptibility results for one organism and returns them in a tidy format.
#' @keywords internal


#' Extracts all susceptibility results for one organism and returns them in a tidy format.
#' @keywords internal


parse_abx_block <- function(org_block,
                            Accession,
                            Patient_name) {

  organism <- get_org_name(org_block)

  rows <- clean_org_block(org_block)

  rows <- rows[
    grepl(
      "%|\\s(S|I|R|S-DD)\\s+Ver",
      rows
    )
  ]


  abx_df <- purrr::map_dfr(
    rows,
    parse_abx_row
  )

  #add ETEST
if (any(grepl("E Test Dilution", org_block)))
  abx_df$method <- "E Test"

   if (any(grepl("E-test Dilution for ET-check", org_block)))
  abx_df$method <- "ET-check"

  #add CARBA 5
if (any(grepl("CARBA 5 Result", org_block)))
  abx_df$method <- "CARBA"

  #add panel
panel <- get_panel(org_block)
abx_df$panel <- panel

 
library(magrittr)
  
  abx_df %>%
    dplyr::mutate(
      Accession = Accession,
      Patient_name = Patient_name,
      Organism = organism,
      .before = 1
    )
}
