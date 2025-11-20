library(targets)
library(nlmixr2targets)
pheno <- function() {
    ini({
        tcl <- log(0.008)
        tv <- log(0.6)
        eta.cl + eta.v ~ c(1, 0.01, 1)
        add.err <- 0.1
    })
    model({
        cl <- exp(tcl + eta.cl)
        v <- exp(tv + eta.v)
        ke <- cl/v
        d/dt(A1) = -ke * A1
        cp = A1/v
        cp ~ add(add.err)
    })
}
list(tar_nlmixr(name = pheno_model, object = pheno, data = nlmixr2data::pheno_sd, 
    est = "saem"))
