# Menuat Library
library(data.table)

# --- Konfigurasi Awal ---
# Menentukan folder tempat files csv tersimpan
folder_path <- "Files"

# Ambil daftar semua files CSV di folder 
csv_files <- list.files(path = folder_path, pattern = "\\.csv$", full.names = TRUE)

# Memastikan ada file CSV yang ditemukan
if (length(csv_files) == 0) {
  stop("Tidak ada file CSV yang ditemukan di folder '", folder_path, "'. Pastikan file ada di sana.")
}

message("Ditemukan ", length(csv_files), " file CSV. Memulai proses penggabungan...")

# --- Memuat dan Menyatukan Semua File ke all_data.csv ---
# Buat list kosong untuk menyimpan setiap data.table
list_of_dts <- list()

# Loop untuk membaca setiap file dan menyimpannya sebagai data.table
for (file in csv_files) {
  message("  Membaca: ", basename(file))
  # Menggunakan fread, agar lebih cepat dari data.table
  # fill=TRUE membantu menangani file dengan jumlah kolom yang tidak konsisten
  dt <- fread(file, fill = TRUE)
  list_of_dts[[length(list_of_dts) + 1]] <- dt
}

# Menggabungkan semua data.table menjadi satu
# Menggunakan do.call(rbind, ...) yang sangat efisien untuk data.table
all_data_raw <- do.call(rbind, list_of_dts)

message("Semua file berhasil digabungkan. Total baris: ", nrow(all_data_raw))

# Simpan data gabungan ke file baru
# Membuat folder 'data' jika belum ada
if (!dir.exists("data")) {
  dir.create("data")
}
fwrite(all_data_raw, file = "data/all_data.csv")
message("File 'all_data.csv' berhasil disimpan di folder 'data/'.")

# Hapus data dari memori untuk menghemat RAM
rm(all_data_raw)