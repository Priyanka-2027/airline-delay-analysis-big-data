library(ggplot2)
library(dplyr)
library(readr)
library(tidyr)

packageVersion("ggplot2")
packageVersion("dplyr")
packageVersion("readr")
packageVersion("tidyr")



# Project results directory
results_path <- file.path(
  Sys.getenv("USERPROFILE"),
  "Desktop",
  "Airline_BigData_Project",
  "Results_v1"
)

# Import all seven result files
year_data <- read_tsv(file.path(results_path, "year_wise_flights_v1.csv"),
                      col_names = FALSE, show_col_types = FALSE)

monthly_data <- read_tsv(file.path(results_path, "monthly_flights_v1.csv"),
                         col_names = FALSE, show_col_types = FALSE)

overall_delay <- read_tsv(file.path(results_path, "overall_delay_v1.csv"),
                          col_names = FALSE, show_col_types = FALSE)

airline_delay <- read_tsv(file.path(results_path, "airline_delay_percentage_v1.csv"),
                          col_names = FALSE, show_col_types = FALSE)

average_delay <- read_tsv(file.path(results_path, "average_arrival_delay_v1.csv"),
                          col_names = FALSE, show_col_types = FALSE)

monthly_delay <- read_tsv(file.path(results_path, "monthly_delay_trend_v1.csv"),
                          col_names = FALSE, show_col_types = FALSE)

delay_causes <- read_tsv(file.path(results_path, "delay_causes_v1.csv"),
                         col_names = FALSE, show_col_types = FALSE)

# Display imported data
print(year_data)
print(airline_delay)
print(delay_causes)


# Assign meaningful column names

names(year_data) <- c("Year", "Total_Flights")

names(monthly_data) <- c(
  "Year", "Month", "Total_Flights"
)

names(overall_delay) <- c(
  "Total_Flights", "Delayed_Flights", "Delay_Percentage"
)

names(airline_delay) <- c(
  "Airline", "Total_Flights", "Delayed_Flights",
  "Delay_Percentage"
)

names(average_delay) <- c(
  "Airline", "Total_Flights", "Average_Arrival_Delay"
)

names(monthly_delay) <- c(
  "Year", "Month", "Eligible_Flights",
  "Delayed_Flights", "Delay_Percentage"
)

names(delay_causes) <- c(
  "Carrier_Delay", "Weather_Delay",
  "NAS_Delay", "Security_Delay"
)

# Check all datasets
print(year_data)
print(monthly_data)
print(overall_delay)
print(airline_delay)
print(average_delay)
print(monthly_delay)
print(delay_causes)

visual_path <- file.path(
  Sys.getenv("USERPROFILE"),
  "Desktop",
  "Airline_BigData_Project",
  "Visualizations_v1"
)

dir.create(visual_path, showWarnings = FALSE, recursive = TRUE)

print(visual_path)


# Visualization 1: Year-wise Flight Volume

library(ggplot2)
library(dplyr)

year_data$Year <- as.factor(year_data$Year)

p1 <- ggplot(year_data,
             aes(x = Year, y = Total_Flights, fill = Year)) +
  geom_col(width = 0.6) +
  geom_text(aes(label = scales::comma(Total_Flights)),
            vjust = -0.5, size = 5) +
  labs(
    title = "Year-wise US Airline Flight Volume",
    subtitle = "Comparison of 2024 and 2025",
    x = "Year",
    y = "Total Number of Flights",
    fill = "Year"
  ) +
  scale_y_continuous(
    labels = scales::comma,
    expand = expansion(mult = c(0, 0.12))
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(face = "bold", size = 16),
    plot.subtitle = element_text(size = 11),
    legend.position = "none"
  )

print(p1)

# Save chart as PNG
ggsave(
  filename = file.path(visual_path, "01_year_wise_flight_volume.png"),
  plot = p1,
  width = 10,
  height = 6,
  dpi = 300
)

list.files(visual_path)


# Visualization 2: Monthly Flight Trends

library(ggplot2)
library(dplyr)

monthly_data$Year <- as.factor(monthly_data$Year)

monthly_data$Month_Name <- factor(
  month.abb[monthly_data$Month],
  levels = month.abb
)

p2 <- ggplot(
  monthly_data,
  aes(x = Month_Name, y = Total_Flights,
      color = Year, group = Year)
) +
  geom_line(linewidth = 1.2) +
  geom_point(size = 3) +
  scale_y_continuous(labels = scales::comma) +
  labs(
    title = "Monthly US Airline Flight Trends",
    subtitle = "Comparison of 2024 and 2025",
    x = "Month",
    y = "Total Number of Flights",
    color = "Year"
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(face = "bold", size = 16),
    axis.text.x = element_text(angle = 45, hjust = 1),
    legend.position = "top"
  )

print(p2)

# Save chart
ggsave(
  filename = file.path(visual_path, "02_monthly_flight_trends.png"),
  plot = p2,
  width = 12,
  height = 6,
  dpi = 300
)


list.files(visual_path)



# Visualization 3: Airline-wise Arrival Delay Percentage

library(ggplot2)
library(dplyr)

airline_delay$Airline <- reorder(
  airline_delay$Airline,
  airline_delay$Delay_Percentage
)

p3 <- ggplot(
  airline_delay,
  aes(x = Airline, y = Delay_Percentage)
) +
  geom_col(fill = "steelblue", width = 0.7) +
  geom_text(
    aes(label = paste0(Delay_Percentage, "%")),
    hjust = -0.15,
    size = 3.5
  ) +
  coord_flip() +
  scale_y_continuous(
    limits = c(0, max(airline_delay$Delay_Percentage) + 5)
  ) +
  labs(
    title = "Airline-wise Arrival Delay Percentage",
    subtitle = "Flights delayed by 15 minutes or more (2024–2025)",
    x = "Airline",
    y = "Arrival Delay Percentage (%)"
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(face = "bold", size = 16)
  )

print(p3)

# Save chart
ggsave(
  filename = file.path(
    visual_path,
    "03_airline_delay_percentage.png"
  ),
  plot = p3,
  width = 10,
  height = 7,
  dpi = 300
)


# Visualization 4: Average Arrival Delay by Airline

library(ggplot2)
library(dplyr)

average_delay$Airline <- reorder(
  average_delay$Airline,
  average_delay$Average_Arrival_Delay
)

p4 <- ggplot(
  average_delay,
  aes(x = Airline, y = Average_Arrival_Delay)
) +
  geom_col(fill = "darkorange", width = 0.7) +
  geom_text(
    aes(label = round(Average_Arrival_Delay, 2)),
    hjust = -0.15,
    size = 3.5
  ) +
  coord_flip() +
  scale_y_continuous(
    expand = expansion(mult = c(0, 0.15))
  ) +
  labs(
    title = "Average Arrival Delay by Airline",
    subtitle = "Average delay in minutes (2024–2025)",
    x = "Airline",
    y = "Average Arrival Delay (Minutes)"
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(face = "bold", size = 16)
  )

print(p4)

# Save chart
ggsave(
  filename = file.path(
    visual_path,
    "04_average_arrival_delay.png"
  ),
  plot = p4,
  width = 10,
  height = 7,
  dpi = 300
)


# Visualization 5: Monthly Arrival Delay Percentage

library(ggplot2)
library(dplyr)

monthly_delay$Year <- as.factor(monthly_delay$Year)

monthly_delay$Month_Name <- factor(
  month.abb[monthly_delay$Month],
  levels = month.abb
)

p5 <- ggplot(
  monthly_delay,
  aes(
    x = Month_Name,
    y = Delay_Percentage,
    color = Year,
    group = Year
  )
) +
  geom_line(linewidth = 1.2) +
  geom_point(size = 3) +
  labs(
    title = "Monthly Arrival Delay Percentage",
    subtitle = "Comparison of US airline delays in 2024 and 2025",
    x = "Month",
    y = "Flights Delayed by 15+ Minutes (%)",
    color = "Year"
  ) +
  scale_y_continuous(
    labels = function(x) paste0(x, "%")
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(face = "bold", size = 16),
    axis.text.x = element_text(angle = 45, hjust = 1),
    legend.position = "top"
  )

print(p5)

# Save chart
ggsave(
  filename = file.path(
    visual_path,
    "05_monthly_delay_percentage.png"
  ),
  plot = p5,
  width = 12,
  height = 6,
  dpi = 300
)




# Step 1: Check original data
print(delay_causes)

# Step 2: Convert delay causes into long format
delay_causes_long <- tidyr::pivot_longer(
  delay_causes,
  cols = everything(),
  names_to = "Delay_Cause",
  values_to = "Total_Delay_Minutes"
)

# Step 3: Rename delay categories
delay_causes_long$Delay_Cause <- dplyr::recode(
  delay_causes_long$Delay_Cause,
  Carrier_Delay = "Carrier",
  Weather_Delay = "Weather",
  NAS_Delay = "National Airspace System",
  Security_Delay = "Security"
)

# Step 4: Display converted data
print(delay_causes_long)



# Visualization 6: Flight Delay Causes

p6 <- ggplot(
  delay_causes_long,
  aes(
    x = reorder(Delay_Cause, Total_Delay_Minutes),
    y = Total_Delay_Minutes
  )
) +
  geom_col(fill = "steelblue", width = 0.65) +
  geom_text(
    aes(label = scales::comma(Total_Delay_Minutes)),
    hjust = -0.1,
    size = 3.5
  ) +
  coord_flip() +
  scale_y_continuous(
    labels = scales::comma,
    expand = expansion(mult = c(0, 0.2))
  ) +
  labs(
    title = "Major Causes of US Airline Flight Delays",
    subtitle = "Total recorded delay minutes, 2024–2025",
    x = "Delay Cause",
    y = "Total Delay Minutes"
  ) +
  theme_minimal()

print(p6)

# Save chart
ggsave(
  file.path(visual_path, "06_flight_delay_causes.png"),
  plot = p6,
  width = 11,
  height = 7,
  dpi = 300
)



# Visualization 7: Overall Arrival Delay Analysis

library(ggplot2)
library(dplyr)

# Prepare chart data
overall_delay_chart <- data.frame(
  Delay_Status = c(
    "Delayed (15+ minutes)",
    "Not delayed (under 15 minutes)"
  ),
  Flights = c(
    overall_delay$Delayed_Flights[1],
    overall_delay$Total_Flights[1] -
      overall_delay$Delayed_Flights[1]
  )
)

# Calculate percentages
overall_delay_chart$Percentage <-
  100 * overall_delay_chart$Flights /
  sum(overall_delay_chart$Flights)



# Visualization 7: Overall Arrival Delay Distribution

# Prepare data
overall_delay_chart <- data.frame(
  Delay_Status = c(
    "Delayed (15+ minutes)",
    "Not delayed (under 15 minutes)"
  ),
  Flights = c(
    overall_delay$Delayed_Flights[1],
    overall_delay$Total_Flights[1] -
      overall_delay$Delayed_Flights[1]
  )
)

# Calculate percentages
overall_delay_chart$Percentage <-
  overall_delay_chart$Flights /
  sum(overall_delay_chart$Flights) * 100

# Create chart
p7 <- ggplot(
  overall_delay_chart,
  aes(x = "", y = Flights, fill = Delay_Status)
) +
  geom_col(width = 1, color = "white") +
  coord_polar(theta = "y") +
  geom_text(
    aes(label = paste0(round(Percentage, 2), "%")),
    position = position_stack(vjust = 0.5),
    size = 5
  ) +
  labs(
    title = "Overall US Airline Arrival Delay Distribution",
    subtitle = "2024–2025",
    fill = "Flight Status"
  ) +
  theme_void() +
  theme(
    plot.title = element_text(
      face = "bold",
      size = 16,
      hjust = 0.5
    ),
    plot.subtitle = element_text(hjust = 0.5)
  )

# Display chart
print(p7)

# Save chart
ggsave(
  filename = file.path(
    visual_path,
    "07_overall_delay_distribution.png"
  ),
  plot = p7,
  width = 9,
  height = 7,
  dpi = 300
)

