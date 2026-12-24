source("renv/activate.R")

# Fits assigned with `:=` (nlmixr2save) are saved in _fits and reused while the
# model, data and options are unchanged. A non-interactive render would also
# reuse a fit made with other package versions, so the folder is named after
# them: upgrading rxode2 or nlmixr2est refits everything. Chapters reuse names
# such as `fit`, so each file is prefixed with its chapter.
local({
  doc <- Sys.getenv("QUARTO_DOCUMENT_FILE")
  if (!nzchar(doc)) return(invisible())
  version <- function(pkg) {
    d <- suppressWarnings(utils::packageDescription(pkg))
    if (!is.list(d)) return(paste0(pkg, "-none"))
    paste(c(pkg, d$Version, substr(d$RemoteSha, 1, 7)), collapse = "-")
  }
  options(
    nlmixr2save.dir = file.path(getwd(), "_fits",
                                paste(version("rxode2"), version("nlmixr2est"), sep = "_")),
    nlmixr2save.prefix = paste0(sub("\\.[^.]*$", "", doc), "-")
  )
})
