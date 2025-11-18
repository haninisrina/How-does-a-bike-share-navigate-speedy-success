library(dplyr)
library(ggplot2)
library(scales)\

#importdata
all_data_station_clean <- read.csv("F:/How does a bike-share navigate speedy success/data/all_data_station_clean.csv")

top_routes_all <- all_data_station_clean %>%
  mutate(rute = paste(start_station_name, "→", end_station_name)) %>%
  group_by(rute, member_casual) %>%
  summarise(jumlah_trip = n(), .groups = "drop")

# Ambil 10 rute terpopuler secara keseluruhan
top10_rute_all <- top_routes_all %>%
  group_by(rute) %>%
  summarise(total_trip = sum(jumlah_trip)) %>%
  slice_max(total_trip, n = 10) %>%
  inner_join(top_routes_all, by = "rute")

plot <- ggplot(top10_rute_all, aes(
  y = reorder(rute, total_trip),
  x = jumlah_trip,
  fill = member_casual
)) +
  geom_col(position = position_dodge(width = 0.8), width = 0.7) +
  geom_text(aes(label = comma(jumlah_trip)),
            position = position_dodge(width = 0.8),
            hjust = -0.1, size = 3) +
  labs(
    title = "Top 10 Most Popular Routes: Comparison Between Casual and Member Riders",
    subtitle = "Displaying the 10 routes with the highest total trips and their distribution by membership type.",
    x = "Number of Trips",
    y = "Route (Start → End)",
    fill = "Membership Type"
  ) +
  scale_x_continuous(labels = label_comma(), expand = expansion(mult = c(0, 0.2))) +
  
  scale_fill_manual(values = c("casual" = "#FF9999", "member" = "#66CCCC")) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(face = "bold", size = 14, hjust = 0),      # rata kiri
    plot.subtitle = element_text(size = 10, color = "gray40", hjust = 0), # rata kiri
    legend.position = "top",
    panel.grid.minor = element_blank(),
    axis.text.y = element_text(size = 8),
    plot.margin = margin(10, 20, 10, 20)  # tambah margin kiri-kanan
  )

# === Simpan hasil ke folder dengan timestamp ===
output_folder <- "F:/How does a bike-share navigate speedy success/hasil_plot"
if (!dir.exists(output_folder)) dir.create(output_folder)

timestamp <- format(Sys.time(), "%Y%m%d_%H%M%S")
output_file <- file.path(output_folder, paste0("Top_10_Most_Popular_Routes_", timestamp, ".png"))

ggsave(
  filename = output_file,
  plot = plot,
  width = 16,
  height = 8,
  dpi = 300
)

cat("Plot successfully saved to:", output_file, "\n")
