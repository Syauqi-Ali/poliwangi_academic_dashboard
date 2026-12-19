# Catatan Uji Persistensi

Siklus diuji di `test/modul_12/persistensi_test.dart` memakai
`ServiceLokalPalsu`; setiap peluncuran ulang membuat layar dan repository baru,
sementara store fake yang sama dipertahankan. Data latihan pada perangkat tidak
diubah.

| Keadaan | Langkah | Hasil aktual |
|---|---|---|
| Data awal | Mulai dengan store kosong dan buka repository lokal | `Baca materi Dart` dan `Rancang layar daftar` tampil. |
| Data tersimpan | Tambahkan `Tugas tambahan satu` dan `Tugas tambahan dua`, buat ulang layar/repository dengan store yang sama | Kedua tugas tambahan tetap tampil setelah restart simulasi. |
| Daftar kosong tersimpan | Hapus semua empat tugas, buat ulang layar/repository dengan store yang sama | `Belum ada tugas.` tampil dan tidak ada baris tugas. |

## Perbandingan Repository

Kedua percobaan memakai tugas tambahan yang sama, `Tugas perbandingan bersama`.
Dengan `RepositoriLokal`, tugas tetap ada setelah layar/repository dibuat ulang
karena JSON berada di store fake yang sama. Dengan `RepositoriMemori`, tugas
tampil sebelum restart simulasi, tetapi repository baru kembali ke dua data
contoh dan tugas tambahan hilang. Aplikasi utama memakai repository lokal;
repository memori hanya dipakai untuk percobaan terisolasi.

## JSON Rusak

`ServiceLokalPalsu` mengembalikan teks `bukan json` pada
`RepositoriLokal.kunci`. Repository meneruskan `StateError('Data tersimpan
rusak.')`, dan widget test memastikan layar menampilkan `Bad state: Data
tersimpan rusak.`.