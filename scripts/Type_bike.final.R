library(tidyverse)
library(gridExtra)

#importdata
all_data_type_bike_clean <- read.csv("F:/How does a bike-share navigate speedy success/data/all_data_type_bike_clean.csv")


# Histogram distribusi durasi perjalanan berdasarkan status keanggotaan
hist_plot <- ggplot(all_data_type_bike_clean, aes(x = rideable_type, fill = member_casual)) +
  geom_bar(alpha = 0.6, position = "dodge") +
  geom_text(
    stat = "count",
    aes(label = scales::comma(..count..)),
    position = position_dodge(width = 0.9),
    vjust = -0.2,
    size = 3
  ) +
  scale_y_continuous(
    labels = scales::label_comma()  # ubah format sumbu Y agar tidak pakai notasi ilmiah
  ) +
  labs(
    title = "Number of Trips by Bike Type and Membership Type",
    subtitle = "Each bar represents the number of trips by bike type and membership type.",
    x = "Bike Type",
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


# === Simpan hasil ke folder dengan timestamp ===
output_folder <- "F:/How does a bike-share navigate speedy success/hasil_plot"
if (!dir.exists(output_folder)) dir.create(output_folder)

timestamp <- format(Sys.time(), "%Y%m%d_%H%M%S")
output_file <- file.path(output_folder, paste0("Number of Trips by Bike Type and Membership Type_", timestamp, ".png"))

ggsave(
  filename = output_file,
  plot = hist_plot,
  width = 8,
  height = 10,
  dpi = 300
)

cat("Plot successfully saved to:", output_file, "\n")