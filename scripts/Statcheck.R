# Run from the skill root with Rscript --vanilla scripts/Statcheck.R input.txt
# Print CSV to stdout and diagnostics to stderr. Never modify the manuscript.
# Method: Nuijten & Polanin (2020), https://doi.org/10.1002/jrsm.1408
# Optional R package: statcheck by Nuijten & Epskamp. See citation("statcheck").

# A limited independent screen for offline systems without the statcheck package.
base_screen <- function(text, alpha, inclusive) {
  num <- "(?:[0-9]+(?:\\.[0-9]+)?|\\.[0-9]+)"
  pattern <- paste0(
    "(?i)(?<![[:alnum:]_])([tfrzq]|\u03c7[2\u00b2]|chi2)",
    "(?:\\s*\\(\\s*(", num, ")(?:\\s*,\\s*(", num, "))?\\s*\\))?",
    "\\s*=\\s*([+-]?", num, ")\\s*,\\s*p\\s*([=<>])\\s*(",
    num, ")(?![[:alnum:]_]|\\.[0-9])")
  hits <- regmatches(text, gregexpr(pattern, text, perl = TRUE))[[1]]
  half_unit <- function(s) {
    digits <- if (grepl(".", s, fixed = TRUE)) nchar(sub(".*\\.", "", s)) else 0L
    0.5 * 10^(-digits)
  }
  check <- function(hit) {
    g <- regmatches(hit, regexec(pattern, hit, perl = TRUE))[[1]]
    kind <- tolower(g[2])
    a <- as.numeric(g[3])
    b <- as.numeric(g[4])
    x <- as.numeric(g[5])
    op <- g[6]
    p <- as.numeric(g[7])
    df <- c(a, b)
    df <- df[!is.na(df)]
    if (length(df) != switch(kind, z = 0L, f = 2L, 1L) ||
        any(!is.finite(df) | df <= 0) || !is.finite(x) || p > 1 ||
        (kind == "r" && abs(x) > 1) ||
        (!kind %in% c("t", "z", "r") && x < 0)) return(NULL)
    tail_p <- function(v) switch(kind,
      t = 2 * pt(-v, a),
      z = 2 * pnorm(-v),
      r = 2 * pt(-v * sqrt(a / (1 - pmin(v, 1)^2)), a),
      f = pf(v, a, b, lower.tail = FALSE),
      pchisq(v, a, lower.tail = FALSE))
    # Bound the range of p implied by rounding the printed statistic.
    delta <- half_unit(g[5])
    lo <- tail_p(abs(x) + delta)
    hi <- tail_p(max(0, abs(x) - delta))
    mismatch <- switch(op,
      "<" = lo >= p,
      ">" = hi <= p,
      "=" = p == 0 || p + half_unit(g[7]) < lo || p - half_unit(g[7]) > hi)
    sig <- function(v) if (inclusive) v <= alpha else v < alpha
    reported_sig <- switch(op, "=" = sig(p), "<" = if (p <= alpha) TRUE else NA,
                           ">" = if (p >= alpha) FALSE else NA)
    decision <- if (!mismatch) FALSE else if (is.na(reported_sig) ||
      sig(lo) != sig(hi)) NA else reported_sig != sig(lo)
    data.frame(raw = hit, computed_p = tail_p(abs(x)), error = mismatch,
               decision_error = decision, stringsAsFactors = FALSE)
  }
  do.call(rbind, lapply(hits, check))
}

screen_text <- function(text, engine = "auto", alpha = 0.05, boundary = "lt",
                        tails = "two") {
  if (!engine %in% c("auto", "statcheck", "base") ||
      !is.finite(alpha) || alpha <= 0 || alpha >= 1 ||
      !boundary %in% c("lt", "le") || !tails %in% c("two", "one"))
    stop("Expected engine auto|statcheck|base, 0 < alpha < 1, lt|le, two|one.")
  if (!nzchar(trimws(text))) stop("No readable text supplied.")
  if (engine == "auto")
    engine <- if (requireNamespace("statcheck", quietly = TRUE)) "statcheck" else "base"
  inclusive <- boundary == "le"
  if (engine == "statcheck") {
    if (!requireNamespace("statcheck", quietly = TRUE))
      stop("statcheck unavailable. Install it with install.packages('statcheck').")
    label <- paste("statcheck", as.character(packageVersion("statcheck")))
    out <- statcheck::statcheck(texts = text, alpha = alpha, pEqualAlphaSig = inclusive,
      OneTailedTests = tails == "one", OneTailedTxt = FALSE, pZeroError = TRUE,
      messages = FALSE)
    if (!is.null(out) && NROW(out)) {
      out <- as.data.frame(out)
      fields <- c("raw", "computed_p", "error", "decision_error")
      if (!all(fields %in% names(out))) stop("Unsupported statcheck output. Check package version.")
      out <- out[, fields, drop = FALSE]
    }
  } else {
    if (tails == "one") stop("One-tailed checks require statcheck and verified direction.")
    label <- "base R (limited fallback)"
    out <- base_screen(text, alpha, inclusive)
  }
  message(label, " | p ", if (inclusive) "<= " else "< ", alpha, " | tails=", tails)
  if (is.null(out) || !NROW(out)) {
    message("No supported tests extracted. Coverage unknown. Review manually.")
    return(NULL)
  }
  message("Extracted: ", nrow(out), " | flagged: ", sum(out$error, na.rm = TRUE),
          " | decision flags: ", sum(out$decision_error, na.rm = TRUE))
  data.frame(engine = label, alpha = alpha, boundary = boundary, tails = tails, out)
}

ensure_statcheck <- function() {
  if (requireNamespace("statcheck", quietly = TRUE)) return(invisible(TRUE))
  lib <- path.expand(strsplit(Sys.getenv("R_LIBS_USER"), .Platform$path.sep, fixed = TRUE)[[1]][1])
  if (is.na(lib) || !nzchar(lib)) lib <- file.path(tempdir(), "statcheck-lib")
  dir.create(lib, recursive = TRUE, showWarnings = FALSE)
  if (!dir.exists(lib) || file.access(lib, 2) != 0) {
    message("Cannot install in the user library. Continuing without installation.")
    return(invisible(FALSE))
  }
  .libPaths(c(lib, .libPaths()))
  if (!requireNamespace("statcheck", quietly = TRUE)) {
    tryCatch(install.packages("statcheck", lib = lib, repos = "https://cloud.r-project.org",
                              dependencies = NA, quiet = TRUE),
             error = function(e) message("Installation failed: ", conditionMessage(e)))
  }
  invisible(requireNamespace("statcheck", quietly = TRUE))
}

main <- function(args) {
  install <- length(args) > 0 && args[1] == "--install"
  if (install) args <- args[-1]
  if (!length(args) || length(args) > 5L)
    stop("Usage: Statcheck.R [--install] FILE [auto|statcheck|base] [alpha] [lt|le] [two|one]")
  file <- args[1]
  ext <- tolower(tools::file_ext(file))
  if (!file.exists(file) || !ext %in% c("txt", "md", "pdf")) stop("Supply an existing .txt, .md or .pdf file.")
  if (install && !identical(args[2], "base")) ensure_statcheck()
  lines <- if (ext == "pdf") {
    if (!requireNamespace("pdftools", quietly = TRUE)) stop("Supply extracted text or install pdftools.")
    pdftools::pdf_text(file)
  } else if (ext %in% c("txt", "md")) {
    readLines(file, warn = FALSE, encoding = "UTF-8")
  } else stop("Supply UTF-8 .txt, .md, or a text-based PDF.")
  opts <- c("auto", "0.05", "lt", "two")
  opts[seq_along(args[-1])] <- args[-1]
  text <- gsub("[[:space:]]+", " ", chartr("\u2212", "-", paste(lines, collapse = " ")))
  report <- screen_text(text, opts[1], as.numeric(opts[2]), opts[3], opts[4])
  if (!is.null(report)) write.csv(report, row.names = FALSE, na = "NA")
}

if (sys.nframe() == 0L) main(commandArgs(trailingOnly = TRUE))
