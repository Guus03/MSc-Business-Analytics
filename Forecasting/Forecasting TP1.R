library(tsibble)
library(dplyr)
library(tsibbledata)

# Exercise 01
# View PBS
head(PBS)

# Index is based on year and month
# Keys are Concession, Type, ATC1, ATC2 [1]
min(PBS$Month)
max(PBS$Month)

# See different values for keys
table(PBS$ATC1)
table(PBS$ATC2)

# Exercise 02
sales_data <- tibble(
  month = rep(seq.Date(from = as.Date('2025-01-01'), by = 'month', length.out = 6), 2),
  product = rep(c('A', 'B'), each = 6), # the argument each = 6 is important to determine the order
  sales = c(10, 12, 15, 14, 18, 20, 8, 9, 12, 11, 13, 15)
)

sales_data2 <- sales_data %>%
  mutate(month = yearmonth(month)) %>%
  as_tsibble(index = month, key = product)

# • Plot sales over time for each product using ggplot2.
library(ggplot2)
sales_data2 %>%
  ggplot(aes(x = month, y = sales, color = product)) +
  geom_line() +
  geom_point() +
  labs(
    title = 'Monthly Sales for Products A and B',
    x = 'Month', y = 'Sales'
  )

# Exercise 03
# Import data and view as tsibble
df <- readr::read_csv('smartphone_sales.csv')
dfts <- as_tsibble(df, index = month, key = model)

# Inspect
head(dfts)

library(ggplot2)
dfts %>%
  ggplot(aes(x = month, y = units_sold, color = model)) +
  geom_line() +
  geom_point() +
  labs(
    title = 'Monthly Sales for models',
    x = 'Month', y = 'Sales'
  )


# Exercise 04
library(tsibbledata)
library(feasts)

# Plot some
autoplot(pelt) # Per year
autoplot(gafa_stock) # Per day

# Filter gafa stock to see max close
gafa_stock %>%
  group_by(Symbol) %>%
  filter(Close == max(Close)) %>%
  select(Symbol, Date, Close)

# Install USgas
install.packages('USgas')
library(USgas)

# As tsibble
usgas <- as_tsibble(us_total, index = year, key = state)

# Filter for New England
usgas_filtered <- usgas %>%
  group_by(state) %>%
  filter(state %in% c('Maine', 'Vermont', 'New Hampshire', 'Massachusetts', 'Connecticut', 'Rhode Island'))

# Plot
library(ggplot2)
usgas_filtered %>%
  ggplot(aes(x = year, y = y, color = state)) +
  geom_line() +
  geom_point() +
  labs(
    title = 'Monthly Consumption',
    x = 'Month', y = 'Consumption'
  )

# Massachusetts has the highest consumption by far, vermont the lowest





