#' Parses a single antibiotic susceptibility result row into its component fields (e.g., antibiotic, MIC, interpretation).
#' @keywords internal


parse_abx_row <- function(x){

# Convert escaped inequality signs into readable values
  x <- gsub("\\\\<", "<", x)
  x <- gsub("\\\\>", ">", x)

# Extract antibiotic name
  drug <- stringr::str_match(
    x,
    "^\\s*([A-Za-z0-9\\-/]+)"
  )[,2]

  if(grepl("%", x)) {

# Extract MIC or KB value
  value <- stringr::str_match(
      x,
      "%([^ ]+)"
    )[,2]

  } else {

    value <- NA_character_

  }

#--------------------------------------------------
# Extract interpretation
#--------------------------------------------------
# S = Susceptible
# I = Intermediate
# R = Resistant
# S-DD = Susceptible Dose Dependent
  
  interp <- stringr::str_match(
    x,
    "(%?S-DD|%?S|%?I|%?R)\\s+Ver"
  )[,2]

  interp <- gsub("^%", "", interp)

  method <- ifelse(
    grepl("mm$", value, ignore.case = TRUE),
    "KB",
    "MIC"
  )

  zone_mm <- ifelse(
  grepl("mm$", value),
  as.numeric(gsub("mm", "", value)),
  NA_real_
)

# Return parsed antibiotic result
  tibble::tibble(
    antibiotic = drug,
    result_value = value,
    zone_mm = zone_mm,
    interpretation = interp, 
    method = method
  
  )
} 


