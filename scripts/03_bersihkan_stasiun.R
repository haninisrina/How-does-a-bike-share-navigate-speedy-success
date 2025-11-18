# Muat library yang dibutuhkan
library(data.table)

message("\n3. Memproses 'all_data_station_clean.csv'...")

# Baca data gabungan mentah yang sudah disimpan
all_data_raw <- fread("data/all_data.csv")

# Buat salinan data.table untuk dimanipulasi
all_data_station_clean <- copy(all_data_raw)

# Daftar kolom stasiun
station_cols <- c("start_station_name", "start_station_id", "end_station_name", "end_station_id")

# Ubah string kosong/spasi menjadi NA menggunakan loop yang efisien
for (col in station_cols) {
  all_data_station_clean[get(col) %in% c("", " "), (col) := NA_character_]
}

# Hapus baris dengan NA pada salah satu kolom stasiun
# Logika ini sudah benar
all_data_station_clean <- all_data_station_clean[
  !is.na(start_station_name) &
  !is.na(start_station_id) &
  !is.na(end_station_name) &
  !is.na(end_station_id)
]

# Simpan hasilnya
fwrite(all_data_station_clean, file = "data/all_data_station_clean.csv")
message("File 'data/all_data_station_clean.csv' berhasil disimpan. Total baris: ", nrow(all_data_station_clean))

# Hapus data dari memori untuk menghemat RAM
rm(all_data_raw, all_data_station_clean)