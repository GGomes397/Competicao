library(dplyr)
library(tidyverse)
df <- read.csv("C:/Users/Acer/Downloads/WDICSV.csv")
unique(df$Country.Name)
length(unique(df$Country.Name))


df_f <- df %>%
  select(Country.Name, Country.Code, Indicator.Code, X1960:X2024) %>%
  pivot_longer(
    cols = X1960:X2024,
    names_to = "Year",
    values_to = "Value"
  ) %>%
  mutate(Year = as.numeric(gsub("X", "", Year))) %>%
  pivot_wider(
    names_from = Indicator.Code,
    values_from = Value
  ) %>%
  arrange(Year)
wdi_am <- df_f|>
  filter(df_f$Country.Name %in% paises_america)
length(unique(wdi_am$Country.Name))
wdi_af <- df_f|>
  filter(df_f$Country.Name %in% paises_africa)
length(unique(wdi_af$Country.Name))
write.csv(df_f, "WDIcsv_limpo.csv", row.names = FALSE)
write.csv(wdi_am, "WDIcsv_am.csv", row.names = FALSE)
write.csv(wdi_af, "WDIcsv_am.csv", row.names = FALSE)
