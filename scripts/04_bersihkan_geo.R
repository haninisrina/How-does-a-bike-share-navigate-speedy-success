# Muat library yang dibutuhkan
library(data.table)
library(geosphere) # Diperlukan untuk perhitungan jarak geografis

message("\n4. Memproses 'all_data_geo_clean.csv' (menghitung jarak tempuh)...")

# Baca data gabungan mentah yang sudah disimpan
all_data_raw <- fread("data/all_data.csv")

# Buat salinan data.table untuk dimanipulasi
all_data_geo_clean <- copy(all_data_raw)

# Daftar kolom geografis
geo_cols <- c("start_lat", "start_lng", "end_lat", "end_lng")

# Ubah string kosong/spasi menjadi NA dan konversi ke numerik
# Menggunakan loop yang efisien dan sintaks data.table
for (col in geo_cols) {
  all_data_geo_clean[get(col) %in% c("", " "), (col) := NA_character_]
}

# Konversi ke numerik
all_data_geo_clean[, (geo_cols) := lapply(.SD, as.numeric), .SDcols = geo_cols]

# Hapus baris dengan NA pada salah satu kolom geografis
all_data_geo_clean <- all_data_geo_clean[
  !is.na(start_lat) & !is.na(start_lng) & !is.na(end_lat) & !is.na(end_lng)
]

# Filter outlier geografis
# Rentang kasar untuk Chicago: Lintang ~41-43, Bujur ~-88 hingga -87
all_data_geo_clean <- all_data_geo_clean[
  start_lat >= 41 & start_lat <= 43 &
  start_lng >= -88 & start_lng <= -87 &
  end_lat >= 41 & end_lat <= 43 &
  end_lng >= -88 & end_lng <= -87
]

# Hitung jarak Haversine (km) dan tambahkan kolom baru
all_data_geo_clean[, distance_km := mapply(function(lon1, lat1, lon2, lat2) {
  # distHaversine membutuhkan (longitude, latitude)
  dist_meters <- geosphere::distHaversine(
    p1 = c(lon1, lat1),
    p2 = c(lon2, lat2)
  )
  return(dist_meters / 1000)
}, start_lng, start_lat, end_lng, end_lat)]

# Filter jarak yang tidak masuk akal (misalnya, 0 km atau terlalu jauh)
all_data_geo_clean <- all_data_geo_clean[distance_km > 0.05 & distance_km < 100]

# Simpan hasilnya
fwrite(all_data_geo_clean, file = "data/all_data_geo_clean.csv")
message("File 'data/all_data_geo_clean.csv' berhasil disimpan. Total baris: ", nrow(all_data_geo_clean))

# Hapus data dari memori
rm(all_data_raw, all_data_geo_clean)