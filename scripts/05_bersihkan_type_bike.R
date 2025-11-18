# Muat library yang dibutuhkan
library(data.table)

message("\n3. Memproses 'all_data_type_bike_clean.csv'...")

# Baca data gabungan mentah yang sudah disimpan
all_data_raw <- fread("data/all_data.csv")

# Buat salinan data.table untuk dimanipulasi
all_data_type_bike_clean <- copy(all_data_raw)


# Daftar kolom stasiun
type_cols <- c("rideable_type", "member_casual")

# Ubah string kosong/spasi menjadi NA menggunakan loop yang efisien
for (col in type_cols) {
  all_data_type_bike_clean[get(col) %in% c("", " "), (col) := NA_character_]
}

# Hapus baris dengan NA pada salah satu kolom stasiun
# Logika ini sudah benar
all_data_type_bike_clean <- all_data_type_bike_clean[
  !is.na(rideable_type) &
  !is.na(member_casual)
]

# Simpan hasilnya
fwrite(all_data_type_bike_clean, file = "data/all_data_type_bike_clean.csv")
message("File 'data/all_data_type_bike_clean.csv' berhasil disimpan. Total baris: ", nrow(all_data_type_bike_clean))

# Hapus data dari memori untuk menghemat RAM
rm(all_data_raw, all_data_type_bike_clean)