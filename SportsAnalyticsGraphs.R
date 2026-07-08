rm(list = ls())

setwd ("Downloads")
library(tidyverse)
library(ggplot2)
library(ggrepel)

data <- read.csv("NBATeamData.csv")



#Regular Season vs Playoff Overall Rating Scatterplot
ggplot(data, aes(x = RegOvr, y = PlayOver, label = Team)) +
  geom_point(size = 2.5) +
  geom_text_repel(size = 2, max.overlaps = Inf) +
  labs(
    title = "Regular Season vs. Playoff Overall Rating",
    x = "Regular Season Overall Rating",
    y = "Playoff Overall Rating"
  ) +
  theme_minimal(base_size = 8)



#Regular Season vs Playoff Offense Rating Scatterplot
ggplot(data, aes(x = RegOff, y = PlayOff, label = Team)) +
  geom_point(size = 2.5) +
  geom_text_repel(size = 2, max.overlaps = Inf) +
  labs(
    title = "Regular Season vs. Playoff Offense Rating",
    x = "Regular Season Offense Rating",
    y = "Playoff Offense Rating"
  ) +
  theme_minimal(base_size = 8)


#Regular Season vs Playoff Defense Rating Scatterplot
ggplot(data, aes(x = RegDef, y = PlayDef, label = Team)) +
  geom_point(size = 2.5) +
  geom_text_repel(size = 2, max.overlaps = Inf) +
  labs(
    title = "Regular Season vs. Playoff Defense Rating",
    x = "Regular Season Defense Rating",
    y = "Playoff Defense Rating"
  ) +
  theme_minimal(base_size = 8)





#Playoff Improvement Bar Chart
ggplot(data,
       aes(reorder(Team, ovrNetChange),
           ovrNetChange,
           fill = ovrNetChange > 0)) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Playoff Rating Changes by Championship Team",
    subtitle = "Overall rating change from regular season to playoffs",
    x = "Net Change",
    y = "Team",
    fill = "Improvement"
  ) +
  theme_minimal(base_size = 8)

change_data <- data %>%
  select(Team, offNetChange, defNetChange, ovrNetChange) %>%
  pivot_longer(
    cols = c(offNetChange, defNetChange, ovrNetChange),
    names_to = "Metric",
    values_to = "NetChange"
  ) %>%
  mutate(
    Metric = recode(
      Metric,
      offNetChange = "Offense",
      defNetChange = "Defense",
      ovrNetChange = "Overall"
    )
  )


#Plot It
ggplot(change_data, aes(x = reorder(Team, NetChange), 
                        y = NetChange, 
                        fill = Metric)) +
  geom_col(position = position_dodge(width = 0.65),
           width = 0.55) +
  coord_flip() +
  labs(
    title = "Playoff Rating Changes by Championship Team",
    subtitle = "Change from regular season to playoffs",
    x = NULL,
    y = "Net Change in Rating",
    fill = "Rating Type"
  ) +
  theme_minimal(base_size = 8) +
theme(
  panel.grid.major.y = element_line(color = "gray85", linewidth = 0.5),
  panel.grid.minor = element_blank()
)


#Playoff Offense vs Defense Identity Scatterplot
ggplot(data, aes(x = PlayOff, y = PlayDef, label = Team)) +
  geom_point(size = 2.5) +
  geom_text_repel(size = 2, max.overlaps = Inf) +
  labs(
    title = "Playoff Offensive vs. Defensive Rating",
    x = "Playoff Offensive Rating",
    y = "Playoff Defensive Rating"
  ) +
  theme_minimal(base_size = 14)

