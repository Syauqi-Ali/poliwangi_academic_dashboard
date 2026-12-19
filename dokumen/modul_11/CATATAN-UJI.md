# Catatan Uji Service dan Pemetaan

## Data Sumber Tidak Sesuai Kontrak

Pada `test/modul_11/repositori_test.dart`, nilai `selesai` sementara diubah dari
`true` menjadi `'true'` dan uji pemetaan dijalankan. Uji gagal dengan
`TypeError: type 'String' is not a subtype of type 'bool' in type cast`, pada
`lib/modul_11/data/repositori_memori.dart`, baris 19, ekspresi
`b['selesai'] as bool`; nilai fake kemudian dikembalikan ke `true`. Uji
`Skenario.kosong` lulus dan menghasilkan daftar kosong tanpa exception, sebab
tidak ada baris yang perlu dipetakan.

## Kebijakan Tiga Kalimat

Saya memilih menolak seluruh respons jika satu baris rusak: pengguna tidak menerima daftar parsial yang tampak lengkap tetapi diam-diam kehilangan tugas, meski akibatnya data valid pada respons itu juga sementara tidak terlihat. Kebijakan tersebut semestinya dijalankan di batas pemetaan repository/DTO dengan error validasi yang menyebut baris dan field, bukan membiarkan cast mentah menjadi `TypeError`; `TugasDto.dariJson` pada Pertemuan 13 saat ini memakai cast `as bool` tanpa validasi eksplisit, sehingga perlu validasi DTO yang konsisten dengan penolakan seluruh respons. `ServiceTugasApi.daftar` memetakan semua baris sebagai satu operasi, jadi satu DTO yang gagal akan menggagalkan seluruh pemanggilan daftar, tetapi pesan validasinya sebaiknya lebih jelas daripada error cast.

## Pemilihan Service

`lib/main.dart` memilih `ServiceSimulasi` bila `SUMBER` kosong atau tidak dikenal,
`ServiceFixture` untuk `--dart-define=SUMBER=fixture`, dan `ServiceTiga` untuk
`--dart-define=SUMBER=tiga`. Data pembeda diverifikasi oleh
`test/modul_11/repositori_test.dart`: simulasi berisi dua tugas contoh, fixture
satu tugas fixture, dan sumber tiga tiga tugas khusus.
Ketiganya dijalankan di Linux dengan `flutter run -d linux --dart-define=SUMBER=tiga`,
`flutter run -d linux --dart-define=SUMBER=fixture`, dan `flutter run -d linux`;
widget tree aktual masing-masing menampilkan tiga tugas sumber tiga, `Tugas dari
fixture`, serta `Baca materi Dart` dan `Rancang layar daftar`.

## Retry Gagal Sekali

`test/modul_11/retry_service_test.dart` memverifikasi pemanggilan pertama
menampilkan error dan tombol `Coba lagi`; pemanggilan kedua mengembalikan satu
tugas dan daftar muncul. Fake menyimpan penghitung `panggilan`: nilai pertama
melempar `StateError`, sedangkan nilai kedua mengembalikan baris valid.