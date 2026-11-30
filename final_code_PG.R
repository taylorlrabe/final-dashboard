
library(tidyverse)
library(readr)

orcas <- read_csv("data/orcas.csv")

library(tidyverse)
library(stringr)

orcas_clean <- orcas %>%
  mutate(duration_seconds = parse_number(duration),
    duration_hours = duration_seconds / 3600,
    vessel = str_trim(vessel)) %>%
  filter(!is.na(vessel),
    !is.na(duration_hours),
    duration_hours > 0)

orcas_clean <- orcas_clean %>%
  mutate(Mike1 = as.integer(str_detect(vessel,
                                  regex("Mike\\s*1", ignore_case = TRUE))),
    Orcinus = as.integer(str_detect(vessel,
                                    regex("Orcinus", ignore_case = TRUE))),
    Chimo = as.integer(str_detect(vessel,
                                  regex("Chimo", ignore_case = TRUE))),
    Morning_Star = as.integer(str_detect(vessel,
                                         regex("Morning\\s*Star", ignore_case = TRUE))),
    Shachi = as.integer(str_detect(vessel,
                                   regex("Shachi", ignore_case = TRUE))),
    KCB_III = as.integer(str_detect(vessel,
                                    regex("KCB\\s*III", ignore_case = TRUE))),
    Orca = as.integer(str_detect(vessel,
                                 regex("\\bOrca\\b", ignore_case = TRUE))))


vessel_long <- orcas_clean %>%
  pivot_longer(cols = c(Mike1, Orcinus, Chimo, Morning_Star,
             Shachi, KCB_III, Orca),
    names_to = "vessel_name",
    values_to = "present") %>%
  filter(present == 1)

vessel_long %>%
  group_by(vessel) %>%
  summarize(encounters = n(),
    total_hours = sum(duration_hours),
    encounter_rate = encounters / total_hours,
    .groups = "drop")

vessel_rates <- vessel_long %>%
  filter(!is.na(duration_hours),
         duration_hours > 0) %>%
  group_by(vessel_name) %>%
  summarize(
    observations = n(),
    total_hours = sum(duration_hours),
    observation_rate = observations / total_hours,
    .groups = "drop")


# encounter rates by vessel

# figure
fig_1_encounter_rate<-ggplot(vessel_rates,
       aes(x = reorder(vessel_name, observation_rate),
           y = observation_rate)) +
  geom_col(fill = "steelblue") +
  coord_flip() +
  labs(title = "Orca Encounter Rates by Vessel",
    x = "Research Vessel",
    y = "Encounters per Recorded Hour") +
  theme_minimal()



vessel_year_rates <- orcas_clean %>%
  pivot_longer(
    cols = c(Mike1, Orcinus, Chimo, Morning_Star,
             Shachi, KCB_III, Orca),
    names_to = "vessel_name",
    values_to = "present"
  ) %>%
  filter(present == 1,
         !is.na(duration_hours),
         duration_hours > 0) %>%
  group_by(year, vessel_name) %>%
  summarize(
    observations = n(),
    total_hours = sum(duration_hours),
    observation_rate = observations / total_hours,
    .groups = "drop"
  )


fig_2_yearly_observations <- ggplot(vessel_year_rates,
       aes(x = factor(year), y = observation_rate, fill = vessel_name)) +
  geom_col(position = "dodge", color = "black") +
  labs(title = "Orca Observation Rates by Vessel and Year", x = "Year",
    y = "Observations per Recorded Encounter-Hour", fill = "Vessel") +
  theme_minimal()


library(tidyverse)

# Keep vessels with enough data, and drop the stray "S" year
min_obs <- 5

plot_data <- vessel_year_rates %>%
  filter(year != "S") %>%
  mutate(year = factor(year)) %>%
  filter(observations >= min_obs) %>%
  mutate(vessel_name = str_replace(vessel_name, "_", " "),
         vessel_name = fct_reorder(vessel_name, observations, .fun = sum, .desc = TRUE))

fig_2_yearly_observations <- ggplot(plot_data,
                                    aes(x = year, y = observation_rate, fill = vessel_name)) +
  geom_col(position = position_dodge2(preserve = "single"),
           width = 0.8) +
  geom_text(aes(label = observations),
            position = position_dodge2(width = 0.8, preserve = "single"),
            vjust = -0.4, size = 3, color = "grey30") +
  scale_fill_brewer(palette = "Set2") +
  scale_y_continuous(expand = expansion(mult = c(0, 0.12))) +
  labs(title = "Orca Observation Rates by Vessel and Year",
       subtitle = paste0("Numbers above bars = number of encounters; ",
                         "vessel-years with fewer than ", min_obs, " encounters omitted"),
       x = NULL,
       y = "Encounters per recorded encounter-hour",
       fill = "Vessel") +
  theme_minimal(base_size = 13) +
  theme(panel.grid.major.x = element_blank(),
        panel.grid.minor = element_blank(),
        legend.position = "top",
        plot.title = element_text(face = "bold"),
        plot.subtitle = element_text(color = "grey40"))

fig_2_yearly_observations

## NA ("new reserch vessels", "NA", "sweet revenge") vessels had less than 5 encounters - they were excluded

fig_1_encounter_rate


