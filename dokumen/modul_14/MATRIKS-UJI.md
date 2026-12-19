# Matriks Uji

Matriks ini menghubungkan setiap kebutuhan (`K-n` pada proposal) dengan uji
yang membuktikannya. Satu baris untuk satu perilaku, termasuk jalur gagal.
Kolom Jenis memakai: manual, unit, widget, atau integrasi.

| Kebutuhan | Skenario | Jenis | Lokasi uji atau catatan | Hasil terakhir | Tanggal |
|---|---|---|---|---|---|
| K-1 | Judul `abc` ditolak, `abcd` diterima | widget | `test/tugas_test.dart` | Lulus | |
| K-1 | Batal tidak menambah tugas | manual | `catatan-uji.md` S2 | Lulus | |
| K-2 | Centang hanya mengubah item yang diketuk | manual | `catatan-uji.md` S1 | Lulus | |
| K-3 | Server menjawab 503, data lama tetap tampil | unit | `test/api_test.dart` | | |
| (isi) | | | | | |

Baris tanpa uji otomatis tetap ditulis, dengan jenis manual dan rujukan ke
catatan uji, agar celah pengujian terlihat.
