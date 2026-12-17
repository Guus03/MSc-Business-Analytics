library(tsibbledata)
library(tsibble)
library(fpp3)
library(dplyr)
library(tidyr)
library(slider)
library(zoo)

# Exercise 01: Strongly stationary process

# Create matrix to save emperical mean and variance
results <- matrix(NA,nrow = 500, ncol = 2)

# Create ts mean 0, sd 1, t = 1, . . ., 500 and save results
for(i in 1:500){
  Y <- rnorm(n = 500, mean = 0, sd = 1)
  results[i,1] <- mean(Y)
  results[i,2] <- var(Y)
}
# What does a single Y look like?
plot(Y, type = 'l')
# Check overall averages
print(mean(results[,1]))
print(mean(results[,2]))
# Very close to 0 and 1
plot(results[,1], type = 'l')
plot(results[,2], type = 'l')

# Process is both strong and weakly stationary 
# Strong stationary states that the future is distributed the same as the past
# No matter where in the ts you look. This series has the same mean, and sd everywhere
# Shifting the window you look at does not change the distribution.

# Process is weakly stationary if expectation is same for full distribution (true)
# Variance is constant in t (true)
# Autocovariance only depends on the lag (ture)



# Exercise 02: Weakly stationary process
# Create matrix to save emperical mean and variance
results <- matrix(NA,nrow = 500, ncol = 500)

# Create ts mean 0, sd root1, t = 1, . . ., 500 and save results
t <- 1:500
for(i in 1:500){
  results[i,] <- cos(t * runif(1, -pi, pi))
}

# What does a single Y look like?
plot(t, results[1,], type = 'l')
# Check overall averages
means <- colMeans(results)
var <- apply(results,2 ,var)

# Plot mean and variance
plot(t, means, type = "l")
abline(h = 0, col = "red")
plot(t, var, type = "l")
abline(h = 0.5, col = "red")

print(mean(means))   # close to 0
print(mean(var))    # close to 0.5



# Exercise 03: Non-stationary process
# Create process
n <- 500
t <- 1:n
S <- matrix(NA, n, 500)
for(i in t){
    S[i, ] <-  cumsum(rnorm(n = 500, mean = 0, sd = 1))
  }

# What does a single S look like?
plot(1:500, S[1,], type = 'l')
# Check overall averages
means <- colMeans(S)
vars <- apply(S,2 ,var)

# Plot mean and variance
plot(t, means, type = "l")
abline(h = 0, col = "red")
plot(t, vars, type = "l")
abline(0, 1^2, col = "red")

print(mean(means))   # close to 0
print(mean(vars))    # 233

# Compute autocovariance
# Autocovariance between every pair of days: a 500 x 500 table
G <- cov(S)

G[100, 300]   # about 100
G[300, 500]   # about 300

# We see very different answer for same t-s so not (weakly) stationary

# Variance (s = t) on the diagonal
plot(t, diag(G), type = "l", ylab = "Var(S_t)")
abline(0, 1, col = "red")



