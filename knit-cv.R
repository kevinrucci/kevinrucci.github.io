# Makes cv.html from cv.Rmd. In RStudio, open cv.Rmd and press Knit.
# It also takes out icon fonts that the page doesn't use, so the file weighs less.
knit_cv <- function(input, ...) {
  out <- rmarkdown::render(input, envir = new.env(), quiet = TRUE)
  x <- paste(readLines(out, encoding = "UTF-8", warn = FALSE), collapse = "\n")
  faces <- regmatches(x, gregexpr("@font-face ?\\{[^}]*\\}", x))[[1]]
  for (f in faces[grepl("font/ttf", faces)]) {
    keep <- grepl("Font Awesome 6 Free", f) && grepl("font-weight: ?900", f)
    x <- sub(f, if (keep) sub(", ?url\\(data:font/ttf[^)]*\\) ?format\\(\"truetype\"\\)", "", f) else "", x, fixed = TRUE)
  }
  con <- file(out, "wb"); writeLines(enc2utf8(x), con, useBytes = TRUE); close(con)
  message("Ready: ", out)
}
