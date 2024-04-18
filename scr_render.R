# 1) remove all .md and .html
# files
Sys.setenv(OPENSSL_CONF="/dev/null")

all_files <- list.files(
  pattern = ".*\\.md|.*\\.html|.*\\.png",
  recursive = TRUE,
  full.names = TRUE
)

# 1.1) execute deletion
# of files
lapply(
  X = all_files,
  unlink,
  force = TRUE
)

# script: render all documents
all_files <- list.files(
  pattern = "*.Rmd",
  recursive = TRUE,
  full.names = TRUE
)


lapply(
  X = all_files,
  FUN = function(path) {
    
    rmarkdown::render(
      input = path,
      rmarkdown::md_document(
        variant = "gfm"
      )
    )
    
  }
)




