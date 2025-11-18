library(tidyverse)
library(gridExtra)

#importdata
all_data_duration_clean <- read.csv("F:/How does a bike-share navigate speedy success/all_data_duration_clean.csv")
all_data_duration_clean$duration_minutes <- all_data_duration_clean$duration_seconds / 60

# Histogram distribusi durasi perjalanan berdasarkan status keanggotaan
hist_plot <- ggplot(all_data_duration_clean, aes(x = duration_minutes, fill = member_casual)) +
  geom_histogram(alpha = 0.6, position = "identity", binwidth = 0.1) +
  scale_x_log10(
    labels = scales::label_number(accuracy = 0.1),  # ubah format label sumbu X
    breaks = c(0.1, 1, 10, 100, 1000)
  ) +
  scale_y_continuous(
    labels = scales::label_comma()  # ubah format sumbu Y agar tidak pakai notasi ilmiah
  ) +
  labs(
    title = "Distribution of Trip Duration by Membership Type",
    subtitle = "Log10 scale is used to better visualize differences between rider types.\nlog10 = 1 ≈ 10 minutes, log10 = 2 ≈ 100 minutes.",
    x = "Trip Duration (minutes, Log10 scale)",
    y = "Number of Trips",
    fill = "Membership Type"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(face = "bold", size = 14),
    plot.subtitle = element_text(size = 10, color = "gray40"),
    legend.position = "top",
    legend.title = element_text(face = "bold"),
    panel.grid.minor = element_blank()
  ) +
  scale_fill_manual(values = c("casual" = "#FF9999", "member" = "#66CCCC"))

# Boxplot sebaran durasi per status keanggotaan
box_plot <- ggplot(all_data_duration_clean, aes(x = member_casual, y = duration_minutes, fill = member_casual)) +
  geom_boxplot(alpha = 0.7, outlier.size = 0.8) +
  scale_y_log10(
    labels = scales::label_number(accuracy = 0.1),
    breaks = c(0.1, 1, 10, 100, 1000)
  ) +
  labs(
    title = "Trip Duration Spread by Membership Type",
    subtitle = "Shows the median and variation of trip duration for each membership type.",
    x = "Membership Type",
    y = "Trip Duration (minutes, Log10 scale)",
    fill = "Membership Type"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(face = "bold", size = 14),
    plot.subtitle = element_text(size = 10, color = "gray40"),
    legend.position = "top",
    legend.title = element_text(face = "bold"),
    panel.grid.minor = element_blank()
  ) +
  scale_fill_manual(values = c("casual" = "#FF9999", "member" = "#66CCCC"))

# Gabungkan kedua plot secara vertikal
combined_plot <- grid.arrange(hist_plot, box_plot, ncol = 1)

# === Simpan hasil ke folder dengan timestamp ===
output_folder <- "F:/How does a bike-share navigate speedy success/hasil_plot"
if (!dir.exists(output_folder)) dir.create(output_folder)

timestamp <- format(Sys.time(), "%Y%m%d_%H%M%S")
output_file <- file.path(output_folder, paste0("Trip_Duration_Distribution_", timestamp, ".png"))

ggsave(
  filename = output_file,
  plot = combined_plot,
  width = 8,
  height = 10,
  dpi = 300
)

cat("Plot successfully saved to:", output_file, "\n")