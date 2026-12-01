library(tidyverse)
library(janitor)

poverty_raw <- read_csv("data/raw/Children_in_absolute_low_income_family.csv")
lifeexp_raw <- read_csv("data/raw/Life_expectancy_in_female__3_years_range.csv")
obesity_raw <- read_csv("data/raw/Year_6_prevalence_of_obesity_1.csv")
glimpse(poverty_raw)
poverty_raw %>% count(`Area Type`)
read_ind <- function(df, name) {
  df %>%
    clean_names() %>%
    filter(area_type != "England") %>%
    select(area_code, area_name, !!name := value)
}

dat <- read_ind(poverty_raw, "poverty") %>%
  left_join(read_ind(lifeexp_raw, "life_exp") %>% select(-area_name),
            by = "area_code") %>%
  left_join(read_ind(obesity_raw, "obesity") %>% select(-area_name),
            by = "area_code") %>%
  mutate(obesity = round(obesity, 1))

nrow(dat)                  # expect 151
sum(!complete.cases(dat))  # expect 6
dat <- drop_na(dat)
nrow(dat)                  # expect 145
summary(dat)
cor(select(dat, poverty, life_exp, obesity))
m1 <- lm(obesity ~ poverty, data = dat)
summary(m1)

m2 <- lm(life_exp ~ poverty, data = dat)
summary(m2)
dat %>%
  mutate(across(c(poverty, life_exp, obesity),
                ~ rank(-.x), .names = "rank_{.col}")) %>%
  filter(area_name == "Sutton")

dat %>%
  mutate(predicted = predict(m1), gap = obesity - predicted) %>%
  filter(area_name == "Sutton") %>%
  select(area_name, poverty, obesity, predicted, gap)
p1 <- ggplot(dat, aes(poverty, obesity)) +
  geom_point(alpha = 0.5) +
  geom_smooth(method = "lm") +
  geom_point(data = filter(dat, area_name == "Sutton"),
             colour = "red", size = 3) +
  labs(x = "Children in absolute low income families (%), 2024/25",
       y = "Year 6 obesity (%), 2025/26",
       caption = "Source: OHID Fingertips") +
  theme_minimal()
p1

ggsave("outputs/poverty_vs_obesity.png", p1, width = 8, height = 5, dpi = 300)
p2 <- ggplot(dat, aes(poverty, life_exp)) +
  geom_point(alpha = 0.5) +
  geom_smooth(method = "lm") +
  geom_point(data = filter(dat, area_name == "Sutton"),
             colour = "red", size = 3) +
  geom_text(data = filter(dat, area_name == "Sutton"),
            aes(label = area_name), colour = "red",
            vjust = -1, fontface = "bold") +
  labs(x = "Children in absolute low income families (%), 2024/25",
       y = "Female life expectancy at birth (years), 2023-25",
       caption = "Source: OHID Fingertips. Life expectancy figures are provisional.") +
  theme_minimal()
p2

ggsave("outputs/poverty_vs_life_expectancy.png", p2,
       width = 8, height = 5, dpi = 300)
write_csv(dat, "data/clean/fingertips_clean.csv")
