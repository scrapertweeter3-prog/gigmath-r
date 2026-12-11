library(gigmath)

half_flag <- "true rate under half headline"
stopifnot(
  half_flag %in% gig_true_hourly(50, 60, 180)$flags,
  !half_flag %in% gig_true_hourly(50, 60, 60)$flags,
  all(c(half_flag, "below floor") %in% gig_true_hourly(50, 60, 180, floor = 15)$flags)
)
