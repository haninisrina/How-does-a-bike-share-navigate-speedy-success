library(dplyr)
library(ggplot2)
library(scales)
library(forcats) 

# Import data
all_data_started_clean <- read.csv("F:/How does a bike-share navigate speedy success/data/all_data_started_clean.csv")

# ==========================
# 📈 DATA WRANGLING DAN PENGURUTAN (FORCATS)
# ==========================

# 1. Hitung total trips per bulan per status keanggotaan
trip_by_month <- all_data_started_clean %>%
  # Perbaikan Data: Urutkan Bulan secara Kronologis (dari Jan ke Des)
  mutate(started_month = factor(started_month, levels = c(
    "Jan", "Feb", "Mar", "Apr", "May", "Jun", 
    "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
  ))) %>%
  group_by(started_month, member_casual) %>%
  summarise(jumlah_trip = n(), .groups = "drop")

# 2. Hitung total trips per hari per status keanggotaan
trip_by_day <- all_data_started_clean %>%
  # Perbaikan Data: Urutkan Hari secara Kronologis (dari Minggu ke Sabtu)
  mutate(started_day = factor(started_day, levels = c(
    "Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"
  ))) %>%
  group_by(started_day, member_casual) %>%
  summarise(jumlah_trip = n(), .groups = "drop")

# 3. Hitung total trips per jam per status keanggotaan
trip_by_hour <- all_data_started_clean %>%
  group_by(started_hour, member_casual) %>%
  summarise(jumlah_trip = n(), .groups = "drop")

# ==========================
# 📊 VISUALISASI DENGAN ESTETIKA FINAL
# ==========================

# 1. Total Trips per Hour by Membership Type (Horizontal)
plot_hour = ggplot(trip_by_hour, aes(x = started_hour, y = jumlah_trip, fill = member_casual)) +
  geom_col(position = "dodge", alpha = 0.8) +
  
  # Filter label untuk menghindari tumpang tindih di jam sepi
  geom_text(
    data = subset(trip_by_hour, jumlah_trip > 50000), 
    aes(label = scales::comma(jumlah_trip)),
    position = position_dodge(width = 0.8), 
    hjust = -0.1, 
    vjust = 0.5, 
    size = 3
  ) +
  
  labs(title = "Total Trips per Hour by Membership Type",
       subtitle = "Each bar represents the number of bike trips started at each hour, categorized by membership type. \nThe timeline (Hour 0 below) highlights peak usage in the morning and evening.",
       x = "Hour of Day",
       y = "Number of Trips",
       fill = "Membership Type") +
   scale_y_continuous(
    labels = scales::label_comma()
   ) +
   coord_flip() +
   theme_minimal(base_size = 12) +
   theme(
    plot.title = element_text(face = "bold", size = 14, hjust = 0.5),
    plot.subtitle = element_text(size = 10, color = "gray40", hjust = 0.5),
    legend.position = "top",
    legend.title = element_text(face = "bold"),
    panel.grid.minor = element_blank()
   ) +
   scale_fill_manual(values = c("casual" = "#FF9999", "member" = "#66CCCC"))

# === Simpan hasil plot_hour ===
output_folder <- "F:/How does a bike-share navigate speedy success/hasil_plot"
if (!dir.exists(output_folder)) dir.create(output_folder)
timestamp <- format(Sys.time(), "%Y%m%d_%H%M%S")
output_file <- file.path(output_folder, paste0("Total_trip_per_Hour_", timestamp, ".png"))
ggsave(filename = output_file, plot = plot_hour, width = 10, height = 16, dpi = 300)
cat("Plot successfully saved to:", output_file, "\n")


# 2. Total Trips per Day by Membership Type (Vertikal)
plot_day = ggplot( trip_by_day, aes(x = started_day, y = jumlah_trip, fill = member_casual)) +
  geom_col(position = "dodge", alpha = 0.8) +
  geom_text(aes(label = scales::comma(jumlah_trip)),
            position = position_dodge(width = 0.8),
            hjust = 0.5, vjust = - 0.5, size = 3) +
  
  labs(title = "Total Trips per Day of Week by Membership Type",
       subtitle = "Each bar shows the number of bike trips by day of the week, grouped by membership type. \nThe chart highlights different riding patterns between casual riders and annual members across weekdays and weekends.",
       x = "Day of Week",
       y = "Number of Trips",
       fill = "Membership Type") +
   scale_y_continuous(
    labels = scales::label_comma()
   ) +
   theme_minimal(base_size = 12) +
   theme(
    plot.title = element_text(face = "bold", size = 14, hjust = 0.5),
    plot.subtitle = element_text(size = 10, color = "gray40", hjust = 0.5),
    legend.position = "top",
    legend.title = element_text(face = "bold"),
    panel.grid.minor = element_blank()
   ) +
   scale_fill_manual(values = c("casual" = "#FF9999", "member" = "#66CCCC"))

# === Simpan hasil plot_day ===
output_folder <- "F:/How does a bike-share navigate speedy success/hasil_plot"
if (!dir.exists(output_folder)) dir.create(output_folder)
timestamp <- format(Sys.time(), "%Y%m%d_%H%M%S")
output_file <- file.path(output_folder, paste0("Total_trip_per_Day_", timestamp, ".png"))
ggsave(filename = output_file, plot = plot_day, width = 10, height = 8, dpi = 300)
cat("Plot successfully saved to:", output_file, "\n")


# 3. Total Trips per Month by Membership Type (Horizontal)
plot_month = ggplot(trip_by_month, aes(x = started_month, y = jumlah_trip, fill = member_casual)) +
  geom_col(position = "dodge",alpha = 0.8) +
  
  geom_text(aes(label = scales::comma(jumlah_trip)),
            position = position_dodge(width = 0.9), 
            hjust = - 0.1, 
            vjust = 0.5, 
            size = 3) +
            
  
  labs(title = "Total Trips per Month by Membership Type",
       subtitle = "Each bar displays the total number of bike trips by month, categorized by membership type. \nThe visualization shows seasonal trends and peak activity during warmer months.",
       x = "Month",
       y = "Number of Trips",
       fill = "Membership Type")+
   scale_y_continuous(
    labels = scales::label_comma()
   ) +
   coord_flip() +
   theme_minimal(base_size = 12) +
   theme(
    plot.title = element_text(face = "bold", size = 14, hjust = 0.5),
    plot.subtitle = element_text(size = 10, color = "gray40", hjust = 0.5),
    legend.position = "top",
    legend.title = element_text(face = "bold"),
    panel.grid.minor = element_blank()
   ) +
   scale_fill_manual(values = c("casual" = "#FF9999", "member" = "#66CCCC"))

# === Simpan hasil plot_month ===
output_folder <- "F:/How does a bike-share navigate speedy success/hasil_plot"
if (!dir.exists(output_folder)) dir.create(output_folder)
timestamp <- format(Sys.time(), "%Y%m%d_%H%M%S")
output_file <- file.path(output_folder, paste0("Total_trip_per_Month_", timestamp, ".png"))
ggsave(filename = output_file, plot = plot_month, width = 10, height = 16, dpi = 300)
cat("Plot successfully saved to:", output_file, "\n")