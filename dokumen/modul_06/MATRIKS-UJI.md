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
| K-6 | Izin lokasi diberikan (`whileInUse`), koordinat dikembalikan | unit | `test/modul_06/lampiran_test.dart` | Lulus: `Berhasil` dengan koordinat terformat | 2026-12-19 |
| K-6 | Izin ditolak, permintaan ulang masih diizinkan | unit | `test/modul_06/lampiran_test.dart` | Lulus: `Ditolak`; permintaan izin dilakukan sekali | 2026-12-19 |
| K-6 | Izin ditolak permanen setelah permintaan | unit | `test/modul_06/lampiran_test.dart` | Lulus: `DitolakPermanen` | 2026-12-19 |
| K-6 | Layanan lokasi mati | unit | `test/modul_06/lampiran_test.dart` | Lulus: `LayananMati`; izin tidak diminta | 2026-12-19 |
| K-6 | Plugin melempar exception saat membaca posisi | unit | `test/modul_06/lampiran_test.dart` | Lulus: exception dipetakan menjadi `Galat` | 2026-12-19 |
| (isi) | | | | | |

Pelaksanaan 2026-12-19: sembilan uji pada `test/modul_06/lampiran_test.dart`
lulus. Aplikasi Modul 06 berhasil dibangun untuk Linux, tetapi koneksi ke
perangkat putus setelah startup. Tidak ada perangkat Android atau iOS yang
tersedia, sehingga hasil keadaan lokasi di atas berasal dari fake dan alur
kamera serta dialog izin native belum diuji pada perangkat.

Baris tanpa uji otomatis tetap ditulis, dengan jenis manual dan rujukan ke
catatan uji, agar celah pengujian terlihat.
