# script: render all documents
all_files <- list.files(pattern = "*.Rmd",
                        recursive = TRUE,
                        full.names = TRUE)


lapply(
  all_files,
  rmarkdown::render,
  output_format = "github_document"
)



