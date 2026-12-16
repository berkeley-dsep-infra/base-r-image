#!/usr/bin/env Rscript

# List of packages to ensure are installed
required_packages <- c("pak")

# Check and install required packages
new_packages <- required_packages[!sapply(required_packages, requireNamespace, quietly = TRUE)]
if (length(new_packages) > 0) {
  install.packages(new_packages, lib = .libPaths()[1])
}

packages <- c(
  "IRkernel@1.3.2",         # required for jupyter R kernel
  "tidyverse@2.0.0",
  "plotly@4.12.1",
  "ggthemes@5.2.0",
  "Matrix@1.7-6",
  "sf@1.1-2",
  "stars@0.7-3",
  "markdown@2.0",
  "ggrepel@0.9.8",
  "infer@1.1.0",
  "janitor@2.2.1",
  "latex2exp@0.9.8",
  "patchwork@1.3.2",
  "tigris@2.2.1",
  "gapminder@1.0.1",
  "gt@1.3.0",
  "kableExtra@1.4.1",
  "RColorBrewer@1.1-3",
  "leaflet@2.2.3",
  "sp@2.2-4",
  "viridis@0.6.5",
  "DT@0.34.0",
  "here@1.0.2",
  "foreign@0.8-91",
  "multcomp@1.4-31",
  "lmtest@0.9-40"

  # When adding or removing packages, note that the last package in this list
  # should not have a trailing comma, but every other package should.

  # When adding, try first installing the packages within a datahub session to
  # verify that you have valid versions for the snapshotted package repository.
)

pak::pkg_install(packages, lib = .libPaths()[1], upgrade = FALSE, ask = FALSE)
