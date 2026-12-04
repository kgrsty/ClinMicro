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

   #add KB-CHECK
if (any(grepl("KB-Check", org_block)))
  abx_df$method <- "KB-Check"

   #add MIC #2
if (any(grepl("MIC#2", org_block)))
  abx_df$method <- "MIC#2"
  
     #add ETEST #2
if (any(grepl("ETEST#2", org_block)))
  abx_df$method <- "ETEST#2"

       #add KB#2
if (any(grepl("KB#2", org_block)))
  abx_df$method <- "KB#2"
  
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
