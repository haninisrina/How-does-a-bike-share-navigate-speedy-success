# Muat library yang dibutuhkan
library(data.table)
library(lubridate)

message("\n3. Memproses 'all_data_started_clean.csv'...")

# Baca data gabungan mentah yang sudah disimpan
all_data_raw <- fread("data/all_data.csv")

# Buat salinan data.table untuk dimanipulasi
all_data_started_clean <- copy(all_data_raw)

# Pastikan kolom waktu bertipe POSIXct
all_data_started_clean[, started_at := ymd_hms(started_at)]

# === Ekstraksi waktu dari started_at ===
all_data_started_clean[, `:=`(
  started_month = month(started_at, label = TRUE, abbr = TRUE),
  started_day   = wday(started_at, label = TRUE, abbr = TRUE),
  started_hour  = hour(started_at)
)]

# Pilih hanya kolom yang benar-benar dibutuhkan
# Sesuaikan sesuai kebutuhan analisis kamu
cols_to_keep <- c(
  "ride_id", 
  "member_casual",   # tipe pengguna (penting untuk analisis)
  "started_at", 
  "started_month", 
  "started_day", 
  "started_hour"
)

# Simpan hanya kolom tersebut
all_data_started_clean <- all_data_started_clean[, ..cols_to_keep]

# Hapus nilai kosong / spasi pada kolom utama
for (col in cols_to_keep) {
  all_data_started_clean[get(col) %in% c("", " "), (col) := NA_character_]
}

# Hapus baris dengan NA pada kolom utama waktu
all_data_started_clean <- all_data_started_clean[
  !is.na(ride_id) &
  !is.na(member_casual) &
  !is.na(started_at) &
  !is.na(started_month) &
  !is.na(started_day) &
  !is.na(started_hour)
]

# Simpan hasilnya
fwrite(all_data_started_clean, file = "data/all_data_started_clean.csv")
message("File 'data/all_data_started_clean.csv' berhasil disimpan. Total baris: ", nrow(all_data_started_clean))

# Bersihkan memori
rm(all_data_raw, all_data_started_clean)
gc()
