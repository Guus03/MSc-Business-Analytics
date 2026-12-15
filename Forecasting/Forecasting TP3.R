library(tsibbledata)
library(tsibble)
library(fpp3)
library(dplyr)
library(tidyr)
library(slider)
library(zoo)

# Exercise 01: Beer production data addative decomposition
# Get data
beer_data <- aus_production %>%
  select(Quarter, Beer) %>%
  filter_index("1992 Q1" ~ "2000 Q4")

# view data
head(beer_data)

# Plot
plot(beer_data$Beer, type = 'l')

# Decompose with loess
trend <- predict(loess(Beer ~ as.numeric(Quarter),data = beer_data))

# Detrend series
beer_data <- beer_data %>%
  mutate(detrended = Beer - trend)

# Get means for each Q
beer_data <- beer_data %>%
  mutate(Qtr = quarter(Quarter, with_year = FALSE)) %>%
  group_by(Qtr) %>%
  mutate(season_manual = mean(detrended, na.rm = TRUE)) %>% # not centered
  ungroup() %>%
  mutate(season_manual = season_manual - mean(unique(season_manual)))

# Remainder
beer_data$remainder_manual <- beer_data$Beer - trend - beer_data$season_manual

# Plot
plot(beer_data$Beer, type = 'l')
plot(trend, type = 'l')
plot(beer_data$season_manual, type = 'l')
plot(beer_data$remainder_manual, type = 'l')


# STL
# • Perform an STL decomposition using STL() from the fpp3 package.
automatic <- beer_data %>%
  model(STL(Beer ~ season(window = 'periodic'), robust = FALSE))

Components <- components(automatic)

# Plot again
autoplot(Components)






# Exercise 02: Additive time series
# Create series
set.seed(42)
nyears <- 10
nquarters <- nyears*4
quarters <- seq(as.yearqtr("1992 Q1"), by = 1/4, length.out = nquarters)
wn <- rnorm(n = nquarters, mean = 0, sd = 5)
seasonal <- rep(c(-5,0,5,10), times = nyears)
trend <- rep(20, times = nquarters)

# Add all together
ts <- trend+seasonal+wn

# Plot series
plot(ts, type = 'l')


# Create tsibble
df <- tibble(
  Quarter = yearquarter(quarters),
  X = ts)

df <- as_tsibble(df, index = Quarter)


# Decompose with loess
trend <- predict(loess(X ~ as.numeric(Quarter),data = df))

# Detrend series
df <- df %>%
  mutate(detrended = X - trend)

# Get means for each Q
df <- df %>%
  mutate(Qtr = quarter(Quarter, with_year = FALSE)) %>%
  group_by(Qtr) %>%
  mutate(season_manual = mean(detrended, na.rm = TRUE)) %>% # not centered
  ungroup() %>%
  mutate(season_manual = season_manual - mean(unique(season_manual)))

# Remainder
df$remainder_manual <- df$X - trend - df$season_manual

# Plot
plot(df$X, type = 'l')
plot(trend, type = 'l')
plot(df$season_manual, type = 'l')
plot(df$remainder_manual, type = 'l')


# STL
# • Perform an STL decomposition using STL() from the fpp3 package.
automatic <- df %>%
  model(STL(X ~ season(window = 'periodic'), robust = FALSE))

Components <- components(automatic)

# Plot again
autoplot(Components)



# Exercise 03: Multiplicative Decomposition
library(datasets)
df <- as_tsibble(AirPassengers)
plot(AirPassengers, type = 'l')

# Transform with log to be able to do additive decomposition
df<- df %>%
  mutate(log_value = log(value))

# Now we follow the same steps
# Decompose with loess
trend <- predict(loess(log_value ~ as.numeric(index),data = df))

# Detrend series
df <- df %>%
  mutate(detrended = log_value - trend)

# Get means for each Q
df <- df %>%
  mutate(Qtr = quarter(index, with_year = FALSE)) %>%
  group_by(Qtr) %>%
  mutate(season_manual = mean(detrended, na.rm = TRUE)) %>% # not centered
  ungroup() %>%
  mutate(season_manual = season_manual - mean(unique(season_manual)))

# Remainder
df$remainder_manual <- df$log_value - trend - df$season_manual

# Plot
plot(df$log_value, type = 'l')
plot(trend, type = 'l')
plot(df$season_manual, type = 'l')
plot(df$remainder_manual, type = 'l')


# STL
# • Perform an STL decomposition using STL() from the fpp3 package.
automatic <- df %>%
  model(STL(log_value ~ season(window = 'periodic'), robust = FALSE))

Components <- components(automatic)

# Plot again
autoplot(Components)





# Exercise 04: Synthetic Multiplicative Time Series
# Create series
set.seed(42)
nyears <- 10
nmonths <- nyears*12
months <- seq(as.yearmon("1992-01"), by = 1/12, length.out = nmonths)
wn <- rnorm(n = nmonths, mean = 25, sd = 5)
seasonal <- rep(c(10,15,20,30,40,45,50,45,40,30,20,15), times = nyears)
trend <- seq(20, 60, length.out= nmonths)

true_trend     <- log(trend) + mean(log(seasonal)) + mean(log(wn))
true_season    <- log(seasonal) - mean(log(seasonal))
true_remainder <- log(wn) - mean(log(wn))

# Add all together
ts <- trend*seasonal*wn

# Plot series
plot(ts, type = 'l')


# Create tsibble
df <- tibble(
  Month = yearmonth(months),
  X = ts)

df <- as_tsibble(df, index = Month)

# Transform with log to be able to do additive decomposition
df<- df %>%
  mutate(log_value = log(X))


# Decompose with loess
trend_manual <- predict(loess(log_value ~ as.numeric(Month),data = df))

# Detrend series
df <- df %>%
  mutate(detrended = log_value - trend_manual)

# Get means for each month
df <- df %>%
  mutate(Mth = month(Month)) %>%
  group_by(Mth) %>%
  mutate(season_manual = mean(detrended, na.rm = TRUE)) %>% # not centered
  ungroup() %>%
  mutate(season_manual = season_manual - mean(unique(season_manual)))

# Remainder
df$remainder_manual <- df$log_value - trend_manual - df$season_manual

# Plot
plot(df$log_value, type = 'l')
plot(trend_manual, type = 'l')
plot(df$season_manual, type = 'l')
plot(df$remainder_manual, type = 'l')


# STL
# • Perform an STL decomposition using STL() from the fpp3 package.
automatic <- df %>%
  model(STL(log_value ~ season(window = 'periodic'), robust = FALSE))

Components <- components(automatic)

# Plot again
autoplot(Components)

