# From the repository root, run Rscript --vanilla tests/Statcheck.R
source("scripts/Statcheck.R")
examples <- paste(
  "t(28) = 2.20, p < .05.", "F(1, 28) = 4.84, p < .05.",
  "r(23) = -.50, p = .011.", "Z = 1.23, p = .03.",
  "\u03c7\u00b2(2) = 5.99, p = .050.", "Q(2) = 5.99, p = .05.")
x <- screen_text(examples, "base")
stopifnot(nrow(x) == 6L, sum(x$error) == 1, x$decision_error[4],
          abs(x$computed_p[4] - 0.2186971) < 1e-6,
          abs(x$computed_p[1] - x$computed_p[2]) < 1e-10)
check <- function(s, ...) screen_text(s, "base", ...)
stopifnot(
  !check("t(28) = 2.2, p = .04")$error,
  check("Z = 1.23, p = .03", alpha = .01)$error,
  !check("Z = 1.23, p = .03", alpha = .01)$decision_error,
  !check("Z = 1.23, p = .05")$decision_error,
  check("Z = 1.23, p = .05", boundary = "le")$decision_error,
  is.na(check("Z = 3.00, p > .01")$decision_error),
  check("Z = 5.00, p = .000")$error,
  is.null(check("p = .04. t(0) = 2, p = .2. r(5) = 1.2, p = .1.")),
  inherits(try(check(examples, tails = "one"), silent = TRUE), "try-error"),
  inherits(try(check(examples, alpha = 1), silent = TRUE), "try-error"))
if (requireNamespace("statcheck", quietly = TRUE)) {
  x <- screen_text("t(28) = 2.20, p < .05. Z = 1.23, p = .03.", "statcheck")
  stopifnot(nrow(x) == 2, sum(x$error) == 1, sum(x$decision_error) == 1,
            is.null(screen_text("No tests here.", "statcheck")))
} else {
  stopifnot(inherits(try(screen_text(examples, "statcheck"), silent = TRUE), "try-error"))
  message("SKIP: statcheck package integration (package unavailable)")
}
message("All executed checks passed.")
