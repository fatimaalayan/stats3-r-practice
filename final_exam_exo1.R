#final_exam_exo1

sd <- 258
sd2 <- 6698
sc <- 48
sc2 <- 270
scd <- 1245
sse <- 40.5 
n <- 10
xbar <- sc/n
ybar <- sd/n
beta1 <- (scd - n * xbar * ybar) / (sc2 - n * xbar^2)
beta1
beta0 <- ybar - beta1*xbar 
beta0
sst <- sd2 - n * (ybar^2)
sst
ssr <- sst - sse
ssr 