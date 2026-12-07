#' Parse organism and antibiotic susceptibility rows into blocks
#' @keywords internal

parse_org_block <- function(org_block,
                            Accession,
                            Patient_name){

# Extract organism name from the Organism:/Panel: line
  organism <- get_org_name(org_block)

 tibble::tibble(
    Accession = Accession,
    Patient_name = Patient_name,
    Organism = organism
  )
}






