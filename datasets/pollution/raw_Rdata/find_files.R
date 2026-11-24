# List all .RData files in your working directory
files <- list.files(pattern = "\\.RData$")

# Check columns inside each file
site_summary <- lapply(files, function(f) {
  env <- new.env()
  load(f, envir = env)
  df <- env[[ls(env)[1]]]
  data.frame(
    file = f,
    site_name = if ("site" %in% names(df)) unique(df$site)[1] else NA,
    has_temp = "temp" %in% tolower(names(df)),
    variables = paste(names(df), collapse = ", ")
  )
})

do.call(rbind, site_summary)
