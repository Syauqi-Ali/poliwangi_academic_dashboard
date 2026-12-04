# Laporan Praktikum: Penerapan MVVM pada Modul 07

**Mata kuliah:** Pemrograman Perangkat Bergerak  
**Nama:** ........................................................  
**NIM:** ...........................................................  
**Kelas:** ........................................................

## 1. Pendahuluan

Praktikum Fase A pada Modul 07 menerapkan pola arsitektur Model-View-ViewModel (MVVM) pada fitur daftar tugas. Fitur yang diamati mencakup memuat daftar, menambahkan tugas, mengubah status selesai, menghapus tugas, serta menampilkan kondisi memuat, kosong, dan gagal.

Tujuan praktikum ini adalah memahami pembagian tanggung jawab antarlapisan, aliran perubahan data menuju antarmuka, dan dampak pemisahan tersebut dibandingkan dengan pendekatan tanpa arsitektur yang menempatkan logika antarmuka dan pengelolaan data dalam satu tempat.

## 2. Penerapan pada Proyek

Implementasi berada di `lib/modul_07/`. Komponennya dibagi sebagai berikut:

| Bagian | Peran pada aplikasi |
|---|---|
| Model/domain | `Tugas` merepresentasikan data tugas; `RepositoriTugas` menetapkan operasi yang tersedia; `Kegagalan` menyediakan jenis kesalahan yang dapat ditangani. |
| View | `DaftarTugasScreen` dan `KartuTugas` menampilkan daftar, formulir, status pemuatan, pesan kesalahan, serta meneruskan interaksi pengguna. |
| ViewModel | `ViewModelDaftarTugas` mengoordinasikan operasi, menangani hasil dan kegagalan, lalu menerbitkan `StateDaftarTugas` melalui `ChangeNotifier`. |
| Data/repository | `RepositoriTugasMemori` menerjemahkan data sumber menjadi model domain dan menormalkan kesalahan penyimpanan. |
| Sumber data | `SumberTugasMemori` menyediakan data contoh dan operasi baca/tulis asinkron di memori. |

Aliran sederhananya:

```mermaid
flowchart LR
  U[Interaksi pengguna] --> V[DaftarTugasScreen]
  V --> VM[ViewModelDaftarTugas]
  VM --> R[Kontrak RepositoriTugas]
  R --> RI[RepositoriTugasMemori]
  RI --> D[SumberTugasMemori]
  D --> RI
  RI --> VM
  VM -->|StateDaftarTugas| V
```

Ketika layar dibuka, `DaftarTugasScreen` meminta ViewModel memuat data. ViewModel mengubah state ke `memuat`, memanggil repository, lalu menerbitkan state `siap` atau `gagal`. `ListenableBuilder` mendengarkan perubahan tersebut dan membangun ulang bagian antarmuka yang relevan. Aksi tambah, ubah status, dan hapus juga melewati ViewModel dan repository, bukan mengubah sumber data langsung dari widget.

Pemisahan ini terlihat pada kontrak `RepositoriTugas`: ViewModel bergantung pada operasi domain, bukan pada detail sumber data. Repository konkret menangani pemetaan baris data ke `Tugas`, validasi judul kosong, dan penerjemahan kesalahan sumber data. State memisahkan status awal, memuat, siap, dan gagal; kondisi daftar kosong diperlakukan sebagai state siap dengan daftar kosong, bukan sebagai kegagalan.

## 3. Hal yang Dipelajari

1. **Tanggung jawab tiap lapisan lebih jelas.** Widget berfokus pada presentasi dan interaksi, ViewModel mengelola state serta alur aksi, sementara repository menangani akses dan pemetaan data.
2. **State antarmuka perlu mewakili kondisi nyata.** Operasi asinkron tidak hanya menghasilkan data, tetapi juga kondisi memuat, kosong, dan gagal. Dengan state eksplisit, layar dapat merespons tiap kondisi secara konsisten.
3. **Kontrak repository mengurangi ketergantungan.** ViewModel menggunakan abstraksi `RepositoriTugas`. Implementasi penyimpanan dapat diganti tanpa perlu menulis ulang aturan tampilan atau alur state, selama kontraknya tetap sama.
4. **Kesalahan dapat ditangani pada lapisan yang tepat.** Repository mengubah kesalahan teknis menjadi kegagalan domain yang lebih bermakna. ViewModel kemudian menyediakan pesan yang aman dan berguna bagi layar.
5. **Pemisahan membuat pengujian lebih mudah disiapkan.** Repository dapat diganti dengan implementasi palsu untuk menguji ViewModel atau layar tanpa harus memakai penyimpanan sebenarnya. Praktik ini merupakan manfaat desain; laporan ini tidak mengklaim bahwa seluruh pengujian Modul 07 tersebut sudah tersedia di proyek.
6. **MVVM bukan pengganti pemilihan penyimpanan.** Sumber data Modul 07 masih berada di memori dan memberi jeda asinkron untuk mensimulasikan akses. Data yang ditambahkan tidak menjadi penyimpanan permanen setelah proses aplikasi berakhir.

## 4. Perbandingan dengan Pendekatan Tanpa Arsitektur

Perbandingan berikut bersifat konseptual untuk fitur yang sama. Pada berkas proyek yang diperiksa, tidak ditemukan versi non-arsitektur Modul 07 sebagai pembanding langsung.

| Aspek | Dengan MVVM pada Modul 07 | Tanpa pemisahan arsitektur |
|---|---|---|
| Letak logika | Alur aksi dan state berada di ViewModel; akses data berada di repository dan sumber data. | Pemanggilan penyimpanan, validasi, pengelolaan state, dan tampilan cenderung bercampur di widget/screen. |
| Perubahan antarmuka | Perubahan widget relatif terpisah dari aturan akses data. | Perubahan fitur data dapat ikut mengubah widget yang sama dan meningkatkan risiko efek samping. |
| Penggantian sumber data | Implementasi konkret dapat diganti di komposisi aplikasi dengan mempertahankan kontrak repository. | Widget sering perlu diubah jika terikat langsung ke cara penyimpanan tertentu. |
| Pengujian | ViewModel atau layar dapat diuji dengan repository pengganti/fake. | Pengujian sering lebih bergantung pada widget dan detail penyimpanan yang dipakai langsung. |
| Biaya awal | Lebih banyak berkas dan konsep yang perlu dipahami. | Lebih cepat dibuat untuk contoh kecil atau prototipe sederhana. |
| Pemeliharaan saat fitur tumbuh | Batas tanggung jawab membantu perubahan dan penelusuran masalah. | Satu widget besar dapat semakin sulit dibaca dan dirawat seiring bertambahnya aturan. |

Untuk tugas kecil, pendekatan tanpa arsitektur dapat terasa lebih ringkas karena tidak memerlukan beberapa kelas perantara. Namun, ketika operasi asinkron, validasi, beberapa kondisi UI, serta kebutuhan penggantian sumber data mulai bertambah, biaya perubahan pada pendekatan tercampur cenderung meningkat. MVVM menambah struktur di awal, tetapi memberi pembagian kerja yang lebih mudah dipahami dan diuji.

## 5. Evaluasi dan Batasan

Struktur Modul 07 menunjukkan pemisahan yang baik untuk tujuan pembelajaran: kontrak repository menjaga ViewModel tidak terikat pada sumber memori, dan state yang eksplisit membuat kondisi layar mudah dikenali. Komposisi dependensi dilakukan pada `Modul07App`, sehingga objek sumber data, repository, dan ViewModel dibentuk dan dikelola di satu tempat.

Batas implementasi saat ini adalah sumber data masih berbasis memori, bukan database atau penyimpanan persisten. Karena itu, penerapan MVVM tidak dengan sendirinya menjamin data tersimpan permanen. Selain itu, abstraksi dan jumlah berkas menambah pekerjaan untuk fitur yang sangat sederhana; penerapannya sebaiknya tetap sebanding dengan kompleksitas kebutuhan.

## 6. Kesimpulan

Dari praktikum Modul 07, saya memahami bahwa MVVM memisahkan tampilan, pengelolaan state, aturan domain, dan akses data melalui batas tanggung jawab yang lebih jelas. Dibandingkan pendekatan tanpa arsitektur, MVVM memerlukan struktur dan kode awal lebih banyak, tetapi lebih siap dipelihara, diuji, dan dikembangkan ketika fitur bertambah. Kesimpulan tersebut tidak berarti MVVM selalu paling tepat untuk semua aplikasi; pemilihannya perlu mempertimbangkan ukuran dan kompleksitas proyek. Pada implementasi ini, lapisan data masih berupa memori, sehingga langkah pengembangan berikutnya adalah mengganti sumber data dengan penyimpanan persisten tanpa mengubah peran utama ViewModel dan layar.