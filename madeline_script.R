library(readr)
library(tidyverse)
library(dplyr)
library(leaflet)
library(leaflet.extras)

orca_link <- paste0("https://raw.githubusercontent.com/jadeynryan/orcas/refs/heads/master/data-raw/cwr_tidy.csv")
orca_tidy <- read.csv(orca_link)

#building the interactive map with leaflet
#first selecting the columns wanted
orca_sightings <- orca_tidy |> 
  select(year, date, pods_or_ecotype, location, begin_longitude, begin_latitude,
         end_longitude, end_latitude, encounter_summary) |> 
  filter(!is.na(begin_longitude)) |>
  filter(!is.na(begin_latitude))

#creating different data sets for the different layers
orca_2017 <- filter(orca_sightings, year == 2017)
orca_2018 <- filter(orca_sightings, year == 2018)
orca_2019 <- filter(orca_sightings, year == 2019)
orca_2020 <- filter(orca_sightings, year == 2020)
orca_2021 <- filter(orca_sightings, year == 2021)
orca_2022 <- filter(orca_sightings, year == 2022)
orca_2023 <- filter(orca_sightings, year == 2023)
orca_2024 <- filter(orca_sightings, year == 2024)

#the orca icon is within the Github folder which is labeled orca.png.
#download and choose this file when making the orca icon
orca_icon <- file.choose()

orcaIcon <- makeIcon(iconUrl = orca_icon,
                     iconWidth = 20,
                     iconHeight = 20)

#builiding the map
leaflet(data = orca_sightings) |> 
  addTiles() |> 
  addMarkers(data = orca_2017,
             ~ begin_longitude, ~ begin_latitude,
                   popup = ~ paste("Date:", date, 
                                   "<br>",
                                   "Pod:", pods_or_ecotype, 
                                   "<br>",
                                   "Encounter Summary:", encounter_summary),
             popupOptions = popupOptions(
                                     maxWidth = 350,
                                     maxHeight = 300,
                                     autoPan = TRUE,
                                     closeButton = TRUE),
                   icon = orcaIcon,
                   clusterOptions = markerClusterOptions(),
             group = "2017") |>
  addMarkers(data = orca_2018,
             ~ begin_longitude, ~ begin_latitude,
             popup = ~ paste("Date:", date, 
                             "<br>",
                             "Pod:", pods_or_ecotype, 
                             "<br>",
                             "Encounter Summary:", encounter_summary), 
             popupOptions = popupOptions(
               maxWidth = 350,
               maxHeight = 300,
               autoPan = TRUE,
               closeButton = TRUE),
             icon = orcaIcon,
             clusterOptions = markerClusterOptions(),
             group = "2018") |>
  addMarkers(data = orca_2019,
             ~ begin_longitude, ~ begin_latitude,
             popup = ~ paste("Date:", date, 
                             "<br>",
                             "Pod:", pods_or_ecotype, 
                             "<br>",
                             "Encounter Summary:", encounter_summary), 
             popupOptions = popupOptions(
               maxWidth = 350,
               maxHeight = 300,
               autoPan = TRUE,
               closeButton = TRUE),
             icon = orcaIcon,
             clusterOptions = markerClusterOptions(),
             group = "2019") |>
  addMarkers(data = orca_2020,
             ~ begin_longitude, ~ begin_latitude,
             popup = ~ paste("Date:", date, 
                             "<br>",
                             "Pod:", pods_or_ecotype, 
                             "<br>",
                             "Encounter Summary:", encounter_summary), 
             popupOptions = popupOptions(
               maxWidth = 350,
               maxHeight = 300,
               autoPan = TRUE,
               closeButton = TRUE),
             icon = orcaIcon,
             clusterOptions = markerClusterOptions(),
             group = "2020") |>
  addMarkers(data = orca_2021,
             ~ begin_longitude, ~ begin_latitude,
             popup = ~ paste("Date:", date, 
                             "<br>",
                             "Pod:", pods_or_ecotype, 
                             "<br>",
                             "Encounter Summary:", encounter_summary), 
             popupOptions = popupOptions(
               maxWidth = 350,
               maxHeight = 300,
               autoPan = TRUE,
               closeButton = TRUE),
             icon = orcaIcon,
             clusterOptions = markerClusterOptions(),
             group = "2021") |>
  addMarkers(data = orca_2022,
             ~ begin_longitude, ~ begin_latitude,
             popup = ~ paste("Date:", date, 
                             "<br>",
                             "Pod:", pods_or_ecotype, 
                             "<br>",
                             "Encounter Summary:", encounter_summary), 
             popupOptions = popupOptions(
               maxWidth = 350,
               maxHeight = 300,
               autoPan = TRUE,
               closeButton = TRUE),
             icon = orcaIcon,
             clusterOptions = markerClusterOptions(),
             group = "2022") |>
  addMarkers(data = orca_2023,
             ~ begin_longitude, ~ begin_latitude,
             popup = ~ paste("Date:", date, 
                             "<br>",
                             "Pod:", pods_or_ecotype, 
                             "<br>",
                             "Encounter Summary:", encounter_summary), 
             popupOptions = popupOptions(
               maxWidth = 350,
               maxHeight = 300,
               autoPan = TRUE,
               closeButton = TRUE),
             icon = orcaIcon,
             clusterOptions = markerClusterOptions(),
             group = "2023") |>
  addMarkers(data = orca_2024,
             ~ begin_longitude, ~ begin_latitude,
             popup = ~ paste("Date:", date, 
                             "<br>",
                             "Pod:", pods_or_ecotype, 
                             "<br>",
                             "Encounter Summary:", encounter_summary), 
             popupOptions = popupOptions(
               maxWidth = 350,
               maxHeight = 300,
               autoPan = TRUE,
               closeButton = TRUE),
              icon = orcaIcon,
             clusterOptions = markerClusterOptions(),
             group = "2024") |>
  addControl(
    html = "<div style='font-size:9px; width:200px; padding:0px;'>
    <h3> Killer Whale Sightings </h3>
    <p> Click on the whale markers for more information </p>",
    position = "topright") |> 
  addLayersControl(
    overlayGroups = c("2017", "2018", "2019", "2020", "2021", "2022", "2023",
                      "2024"),
    options = layersControlOptions(collapsed = FALSE)) |> 
  setMaxBounds(lng1 = -128, lng2 = -121, lat1 = 55, lat2 = 47) |> 
  fitBounds(lng1 = -128, lng2 = -121, lat1 = 50, lat2 = 47)


