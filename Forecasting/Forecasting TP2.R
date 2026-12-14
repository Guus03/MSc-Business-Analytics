library(tsibble)
library(dplyr)
library(tsibbledata)
library(ggplot2)

# Exercise 02
# Simulate white noise
wn <- rnorm(n = 500, mean = 0, sd = 5)
n <- length(wn)

# Plot
plot(wn, type = "l")

# Get covariance
distance <- wn - mean(wn)
autocovariance <- numeric(n)
for(h in 0:(n-1)){
  autocovariance[h+1] <- sum(distance[1:(n-h)] * distance[(1+h):n]) / n
}

# Get auto covariance
autocorrelation <- autocovariance / autocovariance[1]

# With acf
acov_r <- acf(wn, lag.max = n-1, type = "covariance", plot = TRUE)$acf
acor_r <- acf(wn, lag.max = n-1, type = "correlation", plot = TRUE)$acf

head(cbind(autocovariance, acov_r, autocorrelation, acor_r))

# dcor doesnt load so create
dcor <- function(x, y) {
  a <- as.matrix(dist(x))
  b <- as.matrix(dist(y))
  
  # Double-center both distance matrices
  A <- a - rowMeans(a) - rep(colMeans(a), each = nrow(a)) + mean(a)
  B <- b - rowMeans(b) - rep(colMeans(b), each = nrow(b)) + mean(b)
  
  dcov2 <- mean(A * B)
  dvar_x <- mean(A * A)
  dvar_y <- mean(B * B)
  
  if (dvar_x <= 0 || dvar_y <= 0) return(0)
  sqrt(dcov2 / sqrt(dvar_x * dvar_y))
}

dr <- sapply(1:20, function(h) dcor(wn[(1+h):n], wn[1:(n-h)]))
round(head(dr), 3)
plot(1:20, dr, type = "h", ylim = c(0, 1), xlab = "lag", ylab = "distance correlation")



# Exercise 03: AR(1) Process
# Simulate white noise
wn <- rnorm(n = 500, mean = 0, sd = 2)
n <- length(wn)
y <- numeric(n)

# Fix out of bounds issue
y[1] <- wn[1]

# Create y
for(i in 2:n){
  y[i] <- wn[i] + 0.7*y[i-1]
}

# Plot
plot(y, type = "l")

# Get covariance
distance <- y - mean(y)
autocovariance <- numeric(n)
for(h in 0:(n-1)){
  autocovariance[h+1] <- sum(distance[1:(n-h)] * distance[(1+h):n]) / n
}

# Get auto covariance
autocorrelation <- autocovariance / autocovariance[1]

# With acf
acov_r <- acf(y, lag.max = n-1, type = "covariance", plot = TRUE)$acf
acor_r <- acf(y, lag.max = n-1, type = "correlation", plot = TRUE)$acf

head(cbind(autocovariance, acov_r, autocorrelation, acor_r))


# dcor doesnt load so create
dcor <- function(x, y) {
  a <- as.matrix(dist(x))
  b <- as.matrix(dist(y))
  
  # Double-center both distance matrices
  A <- a - rowMeans(a) - rep(colMeans(a), each = nrow(a)) + mean(a)
  B <- b - rowMeans(b) - rep(colMeans(b), each = nrow(b)) + mean(b)
  
  dcov2 <- mean(A * B)
  dvar_x <- mean(A * A)
  dvar_y <- mean(B * B)
  
  if (dvar_x <= 0 || dvar_y <= 0) return(0)
  sqrt(dcov2 / sqrt(dvar_x * dvar_y))
}

dr <- sapply(1:20, function(h) dcor(y[(1+h):n], y[1:(n-h)]))
round(head(dr), 3)
plot(1:20, dr, type = "h", ylim = c(0, 1), xlab = "lag", ylab = "distance correlation")




# Exercise 04: MA(1) Process
# Simulate white noise
wn <- rnorm(n = 500, mean = 0, sd = 2)
n <- length(wn)
y <- numeric(n)

# Fix out of bounds issue
y[1] <- wn[1]

# Create y
for(i in 2:n){
  y[i] <- wn[i] + 0.5*wn[i-1]
}

# Plot
plot(y, type = "l")

# Get covariance
distance <- y - mean(y)
autocovariance <- numeric(n)
for(h in 0:(n-1)){
  autocovariance[h+1] <- sum(distance[1:(n-h)] * distance[(1+h):n]) / n
}

# Get auto covariance
autocorrelation <- autocovariance / autocovariance[1]

# With acf
acov_r <- acf(y, lag.max = n-1, type = "covariance", plot = TRUE)$acf
acor_r <- acf(y, lag.max = n-1, type = "correlation", plot = TRUE)$acf

head(cbind(autocovariance, acov_r, autocorrelation, acor_r))

# dcor doesnt load so create
dcor <- function(x, y) {
  a <- as.matrix(dist(x))
  b <- as.matrix(dist(y))
  
  # Double-center both distance matrices
  A <- a - rowMeans(a) - rep(colMeans(a), each = nrow(a)) + mean(a)
  B <- b - rowMeans(b) - rep(colMeans(b), each = nrow(b)) + mean(b)
  
  dcov2 <- mean(A * B)
  dvar_x <- mean(A * A)
  dvar_y <- mean(B * B)
  
  if (dvar_x <= 0 || dvar_y <= 0) return(0)
  sqrt(dcov2 / sqrt(dvar_x * dvar_y))
}

dr <- sapply(1:20, function(h) dcor(y[(1+h):n], y[1:(n-h)]))
round(head(dr), 3)
plot(1:20, dr, type = "h", ylim = c(0, 1), xlab = "lag", ylab = "distance correlation")
