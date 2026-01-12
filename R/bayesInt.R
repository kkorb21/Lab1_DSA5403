#' Launch the Bayes Integral Shiny App
#'
#' This function launches the interactive Shiny application included in the
#' package. The app provides dynamic visualizations for Bayesian integral
#' concepts and related probability demonstrations.
#'
#' @return Launches a Shiny application. Called for its side effect.
#'
#' @importFrom shiny shinyAppDir
#'
#' @examples
#' \dontrun{
#'   bayesInt()
#' }
bayesInt <- function() {
  app_dir <- system.file("app", package = "Lab1KorbDSA5403")
  shiny::shinyAppDir(appDir = app_dir)
}

