
# Folder for csv
output_dir <- "raw_csv"
dir.create(output_dir, showWarnings = TRUE)

# List all Rdata files from folder
all_files <- list.files(path = "Rdata", pattern = "\\.RData$", full.names = TRUE)

# Convert Rdata to csv
for (f in all_files) {
  env <- new.env()
  objs <- load(f, envir = env) # obj_name is the pointer
  
  for (o in objs) {
    df <- get(o, envir = env) # dereferences pointer to get data object
    if (is.data.frame(df)) {
      write.csv(df, file = file.path(output_dir, paste0(o, ".csv")), row.names = FALSE)
    }
  }
}
