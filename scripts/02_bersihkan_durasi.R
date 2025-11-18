# Muat library yang dibutuhkan
library(data.table)
library(lubridate)
message("\n2. Memproses 'all_data_duration_clean.csv'...")

# Baca data gabungan mentah yang sudah disimpan
all_data_raw <- fread("data/all_data.csv")

# === Perbaikan Kode Anda Dimulai di Sini ===

# Buat salinan data.table untuk dimanipulasi
# Ini penting agar data mentah tidak berubah
all_data_duration_clean <- copy(all_data_raw)

# Konversi string kosong/spasi ke NA
# Logika loop Anda sudah benar dan efisien, jadi kita pertahankan
cols <- c("started_at", "ended_at")
for (col in cols) {
  all_data_duration_clean[get(col) %in% c("", " "), (col) := NA_character_]
}

# Hapus baris NA
# Kode Anda sudah benar, tidak ada perubahan
all_data_duration_clean <- all_data_duration_clean[!is.na(started_at) & !is.na(ended_at)]

# Konversi ke POSIXct dengan lebih cepat
# Kode Anda sudah benar, tidak ada perubahan
all_data_duration_clean[, started_at := ymd_hms(started_at, quiet = TRUE)]
all_data_duration_clean[, ended_at := ymd_hms(ended_at, quiet = TRUE)]

# Hapus baris gagal konversi
# Kode Anda sudah benar, tidak ada perubahan
all_data_duration_clean <- all_data_duration_clean[!is.na(started_at) & !is.na(ended_at)]

# Hitung durasi
# Kode Anda sudah benar, tidak ada perubahan
all_data_duration_clean[, duration_seconds := as.numeric(difftime(ended_at, started_at, units = "secs"))]

# Filter durasi tak masuk akal
# Kode Anda sudah benar, kita bisa tambahkan filter yang lebih ketat jika perlu
all_data_duration_clean <- all_data_duration_clean[duration_seconds > 0]

# Simpan hasilnya
# Perbaikan: Perlu ada folder 'data/' dan nama objek yang disimpan harus sama.
# Di kode Anda, nama objeknya adalah all_data_duration_clean, bukan all_data_duration_clean_dt
fwrite(all_data_duration_clean, file = "data/all_data_duration_clean.csv")
message("File 'data/all_data_duration_clean.csv' berhasil disimpan. Total baris: ", nrow(all_data_duration_clean))