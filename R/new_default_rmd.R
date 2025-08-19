new_default_rmd <- function(path = getwd()) {
  # derive default name = directory name + .Rmd
  dir_name  <- basename(normalizePath(path))
  file_name <- paste0(dir_name, ".Rmd")
  file_path <- file.path(path, file_name)

  rmarkdown::draft(
    file     = file_path,
    template = "default-template",
    package  = "RmdTemplates",
    edit     = FALSE
  )


  lines <- readLines(file_path, warn = FALSE)
  creation_line <- paste0('date_of_creation: "', Sys.Date(), '"')

  # replace if present
  lines <- sub("^\\s*date_of_creation\\s*:.*$", creation_line, lines)

  writeLines(lines, file_path)
  file.edit(file_path)
  invisible(file_path)
}
