# Catatan Uji State Bersama

## Hasil

Kondisi awal untuk setiap skenario adalah aplikasi baru dengan dua tugas contoh,
`Baca materi Dart` dan `Rancang layar daftar`, keduanya berstatus belum selesai.
Hasil aktual berikut berasal dari widget test `test/modul_10/detail_bersama_test.dart`.

| Skenario | Kondisi awal | Tindakan | Hasil yang diharapkan | Hasil aktual |
|---|---|---|---|---|
| Perubahan dari daftar | Dua tugas belum selesai | Centang `Baca materi Dart`, lalu buka detailnya | Checkbox pada detail sudah tercentang | Lulus: checkbox detail tercentang dan ringkasan menunjukkan `1 dari 2 selesai`. |
| Perubahan dari detail | Dua tugas belum selesai | Buka detail, centang lalu hilangkan centang, kemudian kembali ke daftar | Ringkasan bergerak dari `0 dari 2 selesai` ke `1 dari 2 selesai`, lalu kembali ke `0 dari 2 selesai`; kartu menunjukkan belum selesai | Lulus: ringkasan mengikuti dua perubahan dan kartu kembali berstatus belum selesai. |
| Pemulihan setelah empty state dan error | Dua tugas belum selesai | Centang `Baca materi Dart`; pilih `kosong`, tunggu selesai; pilih `gagal`, tunggu selesai; pilih `berhasil`, tunggu selesai | Empty state dan pesan error tampil pada skenario masing-masing; daftar berhasil kembali dengan tugas tetap tercentang | Lulus: empty state dan error tampil, lalu `Baca materi Dart` kembali dengan checkbox tercentang. |

## Kepemilikan State

`DaftarTugasLayar` memiliki notifier: state layar membuat `_state` satu kali di
`initState()`, memberikannya ke `DetailBersamaLayar`, dan memanggil `_state.dispose()`
di `dispose()`. Daftar dan detail mendengarkan objek notifier yang sama melalui
`ListenableBuilder`. Constructor `DetailBersamaLayar` menerima `state` dan `index`;
checkbox memanggil `state.ubah(index)`, lalu `notifyListeners()` membangun ulang
kedua layar dari `state.daftar` yang sama.

`_perbaruiDaftar` menyimpan perubahan ke `_daftarKerja` sekaligus `_daftar`, lalu
memanggil `notifyListeners()`. Pemuatan `kosong` mengganti daftar tampilan dan
kegagalan mempertahankan status error, tetapi keduanya tidak menghapus `_daftarKerja`.
Saat `muat(Skenario.berhasil)` dipanggil, notifier menampilkan kembali `_daftarKerja`.
Perubahan bertahan selama notifier yang sama masih digunakan; penyimpanan setelah
aplikasi ditutup dibahas pada Pertemuan 12.