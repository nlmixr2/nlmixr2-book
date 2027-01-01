# Times every estimation method in nlmixr2est, for chapter 16.
#
# Rscript estimation-benchmark.R <method> <problem> <output folder>
#
# Each call fits one method in a new R session with the default options: once to
# include the time to build the model, and then again (up to three times) with
# the model already built. The exception to the default options is vae: its
# covariate search is turned off, so that it fits the same model as the other
# methods. theo_sd has a weight column, which it would otherwise add to the model.
# estimation-benchmark.csv has the combined results. We
# ran three methods at a time, and stopped any that took more than 1500 seconds.
# The vae fit of theo_sd was timed later than the others, on the same laptop.
suppressMessages(library(nlmixr2est))
args <- commandArgs(TRUE)
if (length(args) > 3) args <- tail(args, 3)
method <- args[1]
problem <- args[2]
rxode2::setRxThreads(4)

# Methods that fit a model without random effects
pooled <- c("bobyqa", "lbfgsb3c", "n1qn1", "newuoa", "nlm", "nlminb", "nls",
            "optim", "neldermead", "bfgs", "cg", "lbfgsb", "sann", "brent",
            "trust", "uobyqa")

theo <- function() {
  ini({
    tka <- 0.48
    tcl <- 1.05
    tv <- 3.50
    eta.ka ~ 0.25
    eta.cl ~ 0.09
    eta.v ~ 0.09
    add.sd <- 0.8
  })
  model({
    ka <- exp(tka + eta.ka)
    cl <- exp(tcl + eta.cl)
    v <- exp(tv + eta.v)
    d/dt(depot) <- -ka * depot
    d/dt(center) <- ka * depot - cl / v * center
    cp <- center / v
    cp ~ add(add.sd)
  })
}

# Two compartments with saturable elimination: no closed-form solution
nonlinear <- function() {
  ini({
    tka <- log(1.5)
    tvm <- log(7)
    tkm <- log(3)
    tvc <- log(15)
    tq <- log(3)
    tvp <- log(30)
    eta.ka ~ 0.1
    eta.vm ~ 0.1
    eta.vc ~ 0.1
    eta.vp ~ 0.1
    prop.sd <- 0.2
  })
  model({
    ka <- exp(tka + eta.ka)
    vm <- exp(tvm + eta.vm)
    km <- exp(tkm)
    vc <- exp(tvc + eta.vc)
    q <- exp(tq)
    vp <- exp(tvp + eta.vp)
    cp <- central / vc
    d/dt(depot) <- -ka * depot
    d/dt(central) <- ka * depot - vm * cp / (km + cp) - q * cp + q * periph / vp
    d/dt(periph) <- q * cp - q * periph / vp
    cp ~ prop(prop.sd)
  })
}
if (problem == "theo") {
  model <- theo
  dat <- nlmixr2data::theo_sd
} else {
  model <- nonlinear
  set.seed(42)
  rxode2::rxSetSeed(42)
  ev <- do.call(rbind, lapply(1:120, function(i) {
    data.frame(ID = i, TIME = c(0, 0.5, 1, 2, 4, 8, 12, 24, 48),
               EVID = c(1, rep(0, 8)),
               AMT = c(c(50, 100, 200, 400)[(i - 1) %% 4 + 1], rep(0, 8)))
  }))
  sim <- suppressMessages(rxode2::rxSolve(
    rxode2::ini(nonlinear, tka = log(1), tvm = log(10), tkm = log(2),
                tvc = log(20), tq = log(4), tvp = log(40), prop.sd = 0.15),
    ev, returnType = "data.frame"
  ))
  dat <- ev
  dat$DV <- 0
  dat$DV[dat$EVID == 0] <- sim$sim
}
if (method %in% pooled) {
  etas <- grep("^eta", rxode2::rxode2(model)$iniDf$name, value = TRUE)
  model <- suppressMessages(nlmixr2est::rmEta(rxode2::rxode2(model), etas))
}

control <- if (method == "vae") vaeControl(covariateSelection = FALSE) else list()

fit_once <- function() {
  set.seed(42)
  rxode2::rxSetSeed(42)
  msg <- NULL
  sink(nullfile())
  on.exit(sink())
  time <- system.time(
    fit <- withCallingHandlers(
      tryCatch(nlmixr2(model, dat, est = method, control = control), error = function(e) e),
      message = function(m) invokeRestart("muffleMessage"),
      warning = function(w) {
        msg <<- c(msg, conditionMessage(w))
        invokeRestart("muffleWarning")
      }
    )
  )[["elapsed"]]
  list(fit = fit, time = time, warnings = unique(msg))
}

first <- fit_once()
fit <- first$fit
again <- numeric()
if (!inherits(fit, "error")) {
  n <- if (first$time < 60) 3 else 1
  if (first$time < 400) again <- replicate(n, fit_once()$time)
}

get <- function(expr) {
  value <- tryCatch(suppressWarnings(suppressMessages(expr)), error = function(e) NA)
  if (length(value) == 0) NA else value[[1]]
}
est <- tryCatch(c(fit$theta, setNames(diag(fit$omega), rownames(fit$omega))),
                error = function(e) numeric())
out <- data.frame(
  problem = problem, method = method, first = first$time,
  repeated = if (length(again)) median(again) else NA,
  ofv = if (inherits(fit, "error")) NA else get(as.numeric(fit$objf)),
  ofvType = if (inherits(fit, "error")) NA else get(as.character(fit$ofvType)),
  estimates = paste(names(est), signif(est, 5), sep = "=", collapse = ";"),
  error = if (inherits(fit, "error")) gsub("\\s+", " ", conditionMessage(fit)) else NA
)
write.csv(out, file.path(args[3], paste0(problem, "-", method, ".csv")), row.names = FALSE)
