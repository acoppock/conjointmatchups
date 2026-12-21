test_that("requested weights and clusters cannot silently disappear", {
  skip_if_not_installed("estimatr")
  d <- data.frame(A_wins = c(0, 0, 0, 1), w = c(1, 1, 1, 9), g = 1)
  expect_equal(afcp(d)$estimate, 0.25)
  expect_equal(afcp(d, weights = "w", by = "g")$estimate, 0.75)
  expect_error(afcp(d, weights = "wt"), "weights")
  expect_error(afcp(d, clusters = "id", by = "g"), "clusters")
})

test_that("a failed fit is reported, not dropped in silence", {
  skip_if_not_installed("estimatr")
  d <- data.frame(A_wins = c(0, 0, 1, 1))
  expect_warning(out <- afcp(d, se_type = "HC9"), "a fit failed")
  expect_equal(nrow(out), 0)
})
