# Proposal Produk Mobile

Templat ini mengikuti RPS teori minggu 7: proposal memuat kebutuhan, alur,
batas sistem, risiko, dan alasan keputusan desain. Isi untuk proyek capstone
kelompok pada milestone M7, lalu perbarui pada setiap milestone berikutnya
(M11 arsitektur, M13 data dan API, M14 keamanan, M15 mutu dan rilis).
Salin ke repository kelompok, misalnya `docs/PROPOSAL.md`.

## 1. Masalah dan pengguna

| Hal | Isi |
|---|---|
| Pernyataan masalah | (satu kalimat: siapa mengalami kesulitan apa, dalam situasi apa) |
| Pengguna utama | (peran, perangkat yang dipakai, kondisi jaringan) |
| Bukti masalah | (wawancara, observasi, data; sebutkan sumbernya) |
| Di luar cakupan | (hal yang sengaja tidak dikerjakan semester ini) |

## 2. Kebutuhan dan kriteria penerimaan

Tulis setiap kebutuhan sebagai perilaku yang dapat diuji. Nomor `K-n`
dipakai lagi pada ADR, risk register, dan matriks uji.

| Kode | Kebutuhan | Kriteria penerimaan |
|---|---|---|
| K-1 | (contoh: pengguna dapat menambah tugas) | (contoh: judul kurang dari 4 karakter ditolak dengan pesan; judul valid tampil di daftar) |
| K-2 | | |

## 3. Peta layar dan alur pengguna

Gambar peta layar (minimal 5 layar untuk capstone) dan satu alur utama dari
membuka aplikasi sampai tujuan pengguna tercapai. Sertakan jalur gagal:
memuat, kosong, galat, dan izin ditolak.

```text
Masuk -> Daftar -> Form tambah -> Daftar (item baru)
                -> Detail
Daftar (gagal memuat) -> Coba lagi
```

## 4. Kepemilikan state dan data

| Data | Pemilik (layar, ViewModel, repository) | Sumber kebenaran | Bertahan setelah aplikasi ditutup? |
|---|---|---|---|
| (contoh: daftar tugas) | | | |

## 5. Arsitektur awal dan asumsi

Gambar lapisan View, ViewModel, Repository, dan Service, lalu tulis asumsi
yang belum terbukti (misalnya "API menyediakan pagination"). Setiap asumsi
penting menjadi ADR (`ADR-TEMPLAT.md`).

## 6. Risiko

Ringkas tiga risiko terbesar dan rujuk `RISIKO.md` untuk daftar lengkapnya.

## 7. Rencana milestone

| Milestone | Artefak | Penanggung jawab |
|---|---|---|
| M7 | Proposal ini, ADR awal, risk register awal | |
| M11 | Diagram arsitektur, ADR state dan lapisan | |
| M13 | Rencana data, API, dan cache | |
| M14 | Rencana autentikasi dan penyimpanan rahasia | |
| M15 | Matriks uji, release checklist | |
| M16 | Presentasi dan design defense | |
