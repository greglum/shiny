test_that("nearPoints keeps the first nearest point on ties", {
  df <- data.frame(x = c(NA, 2, 4, 6), y = 5)
  click <- list(
    x = 5,
    y = 5,
    coords_img = list(x = 50, y = 50),
    img_css_ratio = list(x = 1, y = 1),
    domain = list(left = 0, right = 10, bottom = 0, top = 10),
    range = list(left = 0, right = 100, bottom = 100, top = 0)
  )
  nearest <- nearPoints(df, click, "x", "y", threshold = Inf, maxpoints = 1)
  expect_equal(nearest$x, 4)
  expect_equal(nrow(nearPoints(df, click, "x", "y", maxpoints = 1)), 0)
})
