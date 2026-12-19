# ADR-0001: Daftar tugas MVP disimpan di memori

Contoh ADR yang sudah diisi untuk aplikasi Tugas Kuliah pada pertemuan 07.

| Hal | Isi |
|---|---|
| Status | Diterima, kemudian digantikan oleh keputusan penyimpanan lokal pada pertemuan 12 |
| Tanggal | Pertemuan 07 |
| Pengambil keputusan | Pemilik repository |
| Kebutuhan terkait | K-1 menambah tugas, K-2 mengubah status |

## Konteks

MVP harus selesai sebelum UTS dan menjalankan seluruh alur: daftar, form,
detail, dan lampiran. Penyimpanan permanen belum dipelajari, dan UTS menguji
perilaku selama aplikasi berjalan, bukan setelah aplikasi ditutup.

## Pilihan yang dipertimbangkan

| Pilihan | Kelebihan | Kekurangan |
|---|---|---|
| A. Field `daftar` pada `State` layar daftar | Sudah ada sejak pertemuan 03, tanpa paket tambahan, mudah diuji | Data hilang saat aplikasi ditutup atau *hot restart* |
| B. `shared_preferences` sekarang | Data bertahan | Menambah paket, serialisasi JSON, dan uji async sebelum UTS |

## Keputusan

Kami memakai pilihan A: daftar hanya hidup di memori selama MVP.

## Akibat

- Lebih mudah: seluruh alur dapat diselesaikan dan diuji pada pertemuan 07.
- Lebih sulit atau tertunda: tugas baru hilang setelah `flutter run` ulang.
  Perilaku ini dicatat sebagai batas versi agar tidak dilaporkan sebagai kerusakan.
- Risiko yang diterima: R-2 pada `RISIKO.md` (data hilang).

## Bukti

`lib/ui/daftar_tugas_layar.dart` menyimpan `daftar` sebagai field `State`.
Skenario: tambah tugas, jalankan ulang aplikasi, daftar kembali ke dua tugas awal.
