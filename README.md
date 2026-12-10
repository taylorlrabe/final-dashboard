# final-dashboard
R Programming for Researchers Final Dashboard 

## Code

All data cleaning, manipulation, analysis, and visualization
were performed using R and RStudio.

### Required Packages

- tidyverse: Data cleaning, manipulation, and visualization
- dplyr: Filtering, grouping, and summarizing data
- tidyr: Restructuring data into long format
- stringr: Identifying and standardizing vessel names
- readr: Parsing observation durations
- ggplot2: Creating data visualizations
- leaflet: Used for creating the interactive map
- leaflet.extras: Has additional features for generating the map
- flexdashboard: creating the flexdashboard

### Data Cleaning and Analysis

The original orca dataset was cleaned by converting observation
durations from seconds to hours, removing missing or invalid
observations, and standardizing vessel names.

Binary indicator variables were created to identify the
presence of seven vessels:

- Mike 1
- Orcinus
- Chimo
- Morning Star
- Shachi
- KCB III
- Orca

The dataset was transformed into long format and grouped by
year and vessel to calculate the following variables:

- Total number of observations
- Total observation hours
- Observation rate (observations per hour)

Observation rates were calculated by dividing the total number
of observations by the total recorded observation hours for
each vessel within each year.

### Data Visualization Observation rates for vessels

Figures were generated using ggplot2 to visualize differences
in orca observation rates among vessels and evaluate changes
in observation rates over time.

### Reproducing the Analysis

1. Download or clone this GitHub repository.
2. Open the R project in RStudio.
3. Install the required R packages.
4. Run the R Markdown file in sequential order to reproduce
   the analysis and associated figures.


