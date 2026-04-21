#' Browse SNA Code Files
#'
#' Lists available SNA code files and displays selected file content.
#'
#' @export
code.SNA.list <- function() {

  # Get path to installed files
  path <- system.file("extdata", "SNA", package = "manban")

  files <- list.files(path)

  if (length(files) == 0) {
    cat("No files found.\n")
    return()
  }

  cat("Select a file to view:\n\n")

  for (i in seq_along(files)) {
    cat(paste0("Press ", i, " : ", files[i], "\n"))
  }

  choice <- as.integer(readline("\nEnter your choice: "))

  if (is.na(choice) || choice < 1 || choice > length(files)) {
    cat("Invalid choice.\n")
    return()
  }

  selected_file <- file.path(path, files[choice])

  cat("\n--- Showing code of", files[choice], "---\n\n")

  content <- readLines(selected_file, warn = FALSE)
  cat(paste(content, collapse = "\n"))
}