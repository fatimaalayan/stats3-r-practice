#exo2_partial_ch2

sx <- 1012.40
sx2 <- 26809.44
sy <- 3218.80
sy2 <- 264857.04
sxy <- 83732.33

n <- 40
xbar <- sx/n
ybar <- sy/n

beta1 <- (sxy - n*xbar*ybar) / (sx2 - n*xbar^2)
beta1
beta0 <- ybar - beta1*xbar
beta0

sse <- 1515
s2 <- sse/(n-2)
s2

sst <- sy2 - n * (ybar^2)
r2 <- (1-(sse/sst))
r2
#Since R^2 = 0.7406, about 74.06% of the total variation in sales revenue (Y) is explained by the linear regression model (by advertising expenditure X). Since R^2 is relatively close to 1, the model fits the data well.

sxx <- (sxy - n*xbar*ybar) 
alpha <- 0.05
se_b1 <- sqrt(s2/sxx)
se_b1
t_cri <- qt(1 - alpha / 2, df = n - 2)   
ci_b1  <- c(beta1 - t_cri * se_b1, beta1 + t_cri * se_b1)
ci_b1

se_b0 <- sqrt((s2 * sx2) / (n * sxx))      
t_obs <- (beta0 - 30) / se_b0              
p_val <- 2 * (1 - pt(abs(t_obs), df = n - 2))
t_obs
p_val
t_cri