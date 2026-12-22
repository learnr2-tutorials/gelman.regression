tutorial_names <- function() {
  learnr2::available_tutorials(package = "gelman.regression")$name
}

tutorial_lines <- function(name) {
  dir <- system.file("tutorials", name, package = "gelman.regression")
  qmd <- list.files(dir, pattern = "\\.qmd$", full.names = TRUE)[1]
  readLines(qmd, warn = FALSE)
}

test_that("every tutorial directory holds a .qmd", {
  tutorials <- learnr2::available_tutorials(package = "gelman.regression")
  skip_if(nrow(tutorials) == 0, "No tutorials yet")
  expect_equal(nrow(tutorials), 22L)
  expect_true(all(tutorials$format == "quarto"))
})

test_that("each tutorial's file name and download prefix match its directory", {
  tutorials <- learnr2::available_tutorials(package = "gelman.regression")
  skip_if(nrow(tutorials) == 0, "No tutorials yet")

  for (i in seq_len(nrow(tutorials))) {
    name <- tutorials$name[i]
    expect_equal(basename(tutorials$path[i]), paste0(name, ".qmd"), label = name)
    contents <- paste(readLines(tutorials$path[i], warn = FALSE), collapse = "\n")
    expect_match(contents, paste0('filename_prefix = "', name, '"'),
                 fixed = TRUE, label = name)
  }
})

test_that("every tutorial passes learnr2's checks", {
  testthat::skip_on_cran()
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  expect_no_error(learnr2::check_tutorials(
    "gelman.regression", render = !is.null(quarto::quarto_path())
  ))
})

test_that("every tutorial file has a portable path", {
  root <- system.file("tutorials", package = "gelman.regression")
  skip_if(!nzchar(root), "No tutorials installed")
  files <- list.files(root, recursive = TRUE)
  paths <- file.path("gelman.regression", "inst", "tutorials", files)
  long <- paths[nchar(paths, type = "bytes") > 100]
  expect_equal(long, character(0))
})

test_that("tutorials follow the book-text, caching, and help-page rules", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    lines <- tutorial_lines(name)
    chapter <- as.integer(sub(".*ordering:\\s*", "",
                              grep("^\\s+ordering:", lines, value = TRUE)[1]))

    expect_true(any(grepl("https://avehtari.github.io/ROS-Examples/", lines, fixed = TRUE)),
                label = paste(name, "links the book"))
    expect_false(any(grepl("Many sentences in this tutorial come from", lines, fixed = TRUE)),
                 label = paste(name, "restates in own words"))
    expect_false(any(grepl("cache: true|analysis_cache", lines)),
                 label = paste(name, "does no caching"))
    expect_false(any(grepl("^#\\| fig-(width|height):", lines)),
                 label = paste(name, "sets no hidden figure size"))
    expect_equal(sum(grepl("run \\?[A-Za-z]", lines)),
                 if (chapter <= 2) 1 else 0,
                 label = paste(name, "help-page exercises"))
  }
})

test_that("screenshot questions accept an image", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    text <- paste(tutorial_lines(name), collapse = "\n")
    calls <- unlist(regmatches(
      text, gregexpr("learnr2::question\\(\n.*?\n\\)\n", text, perl = TRUE)
    ))
    shots <- calls[grepl("screenshot", calls)]
    expect_true(all(grepl("allow_image = TRUE", shots, fixed = TRUE)),
                label = paste(name, "screenshot questions set allow_image"))
  }
})

test_that("tutorials have default components", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    contents <- paste(tutorial_lines(name), collapse = "\n")
    expect_match(contents, "learnr2::student_info()", fixed = TRUE, label = name)
    expect_match(contents, "learnr2::download_answers_button(", fixed = TRUE, label = name)
  }
})

shared_files <- function(lines) {
  text <- paste(lines, collapse = " ")
  m <- regmatches(text, gregexpr(
    'system\\.file\\(\\s*"tutorials",\\s*"[^"]+",\\s*"data",\\s*"[^"]+"', text
  ))[[1]]
  data.frame(
    home = sub('.*"tutorials",\\s*"([^"]+)".*', "\\1", m),
    file = sub('.*"data",\\s*"([^"]+)"$', "\\1", m)
  )
}

test_that("tutorial data files exist, are used, and are documented", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    dir <- system.file("tutorials", name, package = "gelman.regression")
    lines <- tutorial_lines(name)
    refs <- unique(unlist(regmatches(
      lines, gregexpr("data/[A-Za-z0-9_.-]+\\.[A-Za-z0-9]+", lines)
    )))
    refs <- setdiff(refs, "data/README.txt")
    files <- setdiff(list.files(file.path(dir, "data")), "README.txt")

    shared <- refs %in% paste0("data/", shared_files(lines)$file)
    for (ref in refs[!shared]) {
      expect_true(file.exists(file.path(dir, ref)), label = paste(name, ref))
    }
    for (file in files) {
      expect_true(paste0("data/", file) %in% refs,
                  label = paste(name, file, "is used"))
    }
    if (length(files) > 0) {
      expect_true(file.exists(file.path(dir, "data", "README.txt")),
                  label = paste(name, "documents its data"))
    }
  }
})

test_that("every download URL points at a file in a tutorial's data/", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")
  prefix <- "https://github.com/learnr2-tutorials/gelman.regression/raw/refs/heads/main/inst/tutorials/"
  pattern <- "https://[^ )`\"]*gelman\\.regression[^ )`\"]*/data/[^ )`\"]+"

  for (name in tutorial_names()) {
    lines <- tutorial_lines(name)
    urls <- unique(unlist(regmatches(lines, gregexpr(pattern, lines))))
    for (url in urls) {
      expect_true(startsWith(url, prefix), label = url)
      home <- sub("/.*", "", substring(url, nchar(prefix) + 1))
      file <- system.file("tutorials", home, "data", basename(url),
                          package = "gelman.regression")
      expect_true(nzchar(file), label = paste(url, "exists"))
    }
  }
})

test_that("a shared data file exists in the tutorial that ships it", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    shared <- shared_files(tutorial_lines(name))
    for (i in seq_len(nrow(shared))) {
      file <- system.file("tutorials", shared$home[i], "data", shared$file[i],
                          package = "gelman.regression")
      expect_true(nzchar(file),
                  label = paste(name, "copies", shared$home[i], shared$file[i]))
    }
  }
})
