library(skimr)
library(palmerpenguins)
library(tidyverse)
library(GGally)

# take a look at penguin data
view(penguins)

# check dimensions of penguin data
dim(penguins)

# get summary of the data
summary(penguins)

# get a summary using skimr
skimr::skim(penguins)

# print the first 6 rows
head(penguins)

# print the last 6 rows
tail(penguins)

# make a pair plot
GGally::ggpairs(penguins)

# make a pairplot with a select number of columns by species
GGally::ggpairs(penguins,
                columns = 3:6,
                ggplot2::aes(colour = species))

# make a histogram of penguin flipper lengths
ggplot(data = penguins, aes(x = flipper_length_mm, fill = species)) + 
  geom_histogram()
