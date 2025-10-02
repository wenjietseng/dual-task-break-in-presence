## packages
packages <- c("dplyr", "ggplot2", "ggdag", "dagitty")
# Install packages not yet installed
installed_packages <- packages %in% rownames(installed.packages())
if (any(installed_packages == FALSE)) {
  install.packages(packages[!installed_packages])
}
# Load packages
lapply(packages, library, character.only = TRUE)

# https://cran.r-project.org/web/packages/ggdag/vignettes/intro-to-ggdag.html

dag <- dagitty("dag{y <- z -> x}")
tidy_dagitty(dag)
dagified <- dagify(x ~ z,
                   y ~ z,
                   exposure = "x",
                   outcome = "y"
)
tidy_dagitty(dagified)
ggdag(dag, layout = "circle") +
  theme_dag()

