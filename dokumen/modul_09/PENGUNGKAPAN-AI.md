# Pengungkapan Penggunaan AI

Templat ini mengikuti RPS praktikum: AI boleh dipakai sebagai asisten dengan pengungkapan, dan kode yang dikumpulkan harus dapat Anda jelaskan serta ubah sendiri pada viva individual. Salin berkas ini ke repositori Anda (misalnya `docs/PENGUNGKAPAN-AI.md`), isi satu entri untuk setiap pemakaian yang memengaruhi hasil kerja, dan perbarui pada setiap checkpoint `pNN`.

Jangan menempelkan rahasia (sandi, token, kunci API, keystore) ke alat AI mana pun, dan jangan menulisnya di berkas ini.

## Identitas

| Hal | Isi |
|---|---|
| Nama dan NIM | |
| Pertemuan atau checkpoint | pNN |
| Tanggal | |

## Entri pemakaian

Salin blok berikut untuk tiap pemakaian.

### Entri 1

| Aspek | Isi |
|---|---|
| Alat dan versi | (misalnya nama asisten, model, mode yang dipakai) |
| Tujuan | (misalnya menjelaskan galat `setState called during build`, menyusun kerangka test) |
| Prompt ringkas | (ringkasan isi permintaan; tuliskan prompt penting apa adanya, tanpa rahasia) |
| Bagian yang dipakai | (berkas dan baris, misalnya `lib/ui/form_tugas_layar.dart` baris 30 sampai 55, dipakai utuh, diubah, atau hanya sebagai ide) |
| Verifikasi manusia | (apa yang Anda lakukan: menjalankan `flutter analyze`, menjalankan test, membaca dokumentasi resmi, mencoba di emulator, membandingkan dengan modul) |
| Keterbatasan | (apa yang salah atau tidak pasti dari jawaban AI, apa yang Anda koreksi, apa yang belum Anda pahami) |

## Pernyataan

Saya menyatakan bahwa entri di atas lengkap sepanjang pengetahuan saya, bahwa seluruh kode yang dikumpulkan telah saya baca dan pahami, dan bahwa tidak ada rahasia yang saya kirim ke alat AI atau simpan di repositori.

Tanda tangan atau nama: ____________________

## Contoh pengisian

| Aspek | Isi |
|---|---|
| Alat dan versi | Asisten AI percakapan, model terbaru per tanggal pemakaian |
| Tujuan | Memahami mengapa `FutureBuilder` memanggil sumber data berulang kali |
| Prompt ringkas | "Mengapa `FutureBuilder` mengulang permintaan setiap build?" beserta potongan `build()` saya |
| Bagian yang dipakai | Penjelasan saja. Saya memindahkan pembuatan `Future` ke `initState` sendiri di `lib/ui/daftar_tugas_layar.dart` |
| Verifikasi manusia | Membaca bagian FutureBuilder di dokumentasi Flutter, lalu menghitung pemanggilan sumber data lewat `print` sebelum dan sesudah perbaikan |
| Keterbatasan | Jawaban awal menyarankan `late final` pada tempat yang salah. Saya koreksi setelah menjalankan aplikasi |

## Bahan untuk viva

Dosen dapat meminta Anda menjelaskan entri mana pun. Siapkan jawaban untuk: apa yang AI usulkan, apa yang Anda ubah, bagaimana Anda tahu hasilnya benar, dan apa yang akan Anda lakukan jika AI tidak tersedia.
