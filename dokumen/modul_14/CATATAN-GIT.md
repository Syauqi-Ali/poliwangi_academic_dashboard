# Catatan Git untuk Tugas Kuliah

Dokumen ini menyiapkan bukti kontribusi (Git evidence) pada RPS praktikum: riwayat commit dapat diaudit, setiap pertemuan meninggalkan checkpoint, dan rahasia tidak pernah masuk repositori.

## 1. Konvensi pesan commit

Format: `jenis(cakupan): ringkasan singkat dalam bahasa Indonesia`

| Jenis | Dipakai untuk |
|---|---|
| `feat` | Fitur baru (`feat(form): tambah validasi judul`) |
| `fix` | Perbaikan galat |
| `test` | Menambah atau memperbaiki test |
| `refactor` | Merapikan tanpa mengubah perilaku |
| `docs` | README, catatan, pengungkapan AI |
| `chore` | Konfigurasi, dependensi |

Aturan: satu commit satu maksud, ringkasan di bawah sekitar 70 karakter, kalimat perintah (`tambah`, bukan `menambahkan`), dan isi commit menjelaskan alasan jika tidak jelas dari diff. Hindari pesan seperti `update`, `fix`, atau `asdf`.

## 2. Checkpoint per pertemuan

Setiap pertemuan diakhiri satu commit yang aplikasinya berjalan, lalu diberi tag `pNN` sesuai nomor pertemuan (`p01` sampai `p15` wajib; `p16` opsional untuk kumpulan akhir).

```bash
flutter analyze && dart format --output=none --set-exit-if-changed lib test
flutter test
git add -A
git status            # periksa: tidak ada keystore, key.properties, atau rahasia
git commit -m "feat(daftar): selesaikan daftar tugas pertemuan 03"
git tag -a p03 -m "Checkpoint pertemuan 03"
git push origin main --tags
```

Mahasiswa yang tertinggal dapat melompat ke checkpoint sebelumnya: `git checkout p05`. Untuk kembali bekerja di cabang utama: `git switch main`.

Daftar tag: `git tag --list`. Menghapus tag yang salah ketik: `git tag -d p03` lalu `git push origin :refs/tags/p03`.

## 3. Bukti kontribusi individual

Dosen memeriksa kontribusi dari riwayat, bukan dari klaim. Pastikan:

1. `git config user.name` dan `git config user.email` sesuai identitas Anda.
2. Commit Anda tersebar sepanjang semester, bukan satu commit besar menjelang tenggat.
3. Pekerjaan kelompok dikerjakan lewat cabang dan pull request yang ditinjau anggota lain.
4. Anda dapat menunjukkan perintah berikut tanpa membuka catatan:

```bash
git log --oneline --author="Nama Anda"
git shortlog -sn --no-merges
git log --stat -- lib/ui/form_tugas_layar.dart
```

5. Entri `PENGUNGKAPAN-AI.md` konsisten dengan riwayat commit.

## 4. Yang tidak boleh di-commit

| Jangan di-commit | Alasan |
|---|---|
| Keystore (`*.jks`, `*.keystore`) | Kehilangan atau kebocoran kunci unggah merusak rilis |
| `android/key.properties` | Berisi sandi keystore |
| Token, kunci API, sandi, berkas `.env` | Rahasia; riwayat Git tidak dapat benar-benar dihapus setelah dibagikan |
| `build/`, `.dart_tool/` | Hasil build, dapat dibuat ulang |
| Berkas `local.properties`, `*.iml` | Konfigurasi mesin lokal |

Baris `.gitignore` yang disarankan:

```gitignore
# Rahasia penandatanganan Android
android/key.properties
**/*.keystore
**/*.jks

# Rahasia lain
.env
*.pem

# Hasil build dan konfigurasi lokal
build/
.dart_tool/
android/local.properties
```

Simpan keystore di luar repositori (misalnya `~/upload-keystore.jks`) dan buat salinan cadangan di tempat aman. Templat berkas penandatanganan ada di `android/key.properties.example`; berkas itu aman di-commit karena hanya berisi tempat kosong.

## 5. Jika rahasia terlanjur di-commit

1. Anggap rahasia itu bocor: ganti sandi atau token, dan buat kunci baru jika perlu.
2. Hapus dari riwayat dengan alat penulis ulang riwayat (misalnya `git filter-repo`), bukan sekadar commit penghapusan.
3. Beri tahu dosen dan catat kejadian di `PENGUNGKAPAN-AI.md` atau refleksi.
