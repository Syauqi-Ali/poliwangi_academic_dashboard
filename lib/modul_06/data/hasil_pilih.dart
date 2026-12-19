/// Sumber lampiran yang dapat dipilih pengguna di form.
enum SumberLampiran { foto, kamera, berkas, lokasi }

/// Hasil satu upaya memilih lampiran.
///
/// Kelas tertutup (sealed) membuat `switch` wajib mencakup semua keadaan,
/// sehingga tidak ada jalur gagal yang terlupa di layar.
sealed class HasilPilih {
  const HasilPilih();
}

/// Lampiran berhasil dipilih; [lampiran] berisi nama berkas atau teks lokasi.
final class Berhasil extends HasilPilih {
  final String lampiran;
  const Berhasil(this.lampiran);
}

/// Pengguna menutup pemilih tanpa memilih. Bukan galat.
final class Dibatalkan extends HasilPilih {
  const Dibatalkan();
}

/// Izin ditolak, tetapi aplikasi masih boleh meminta lagi.
final class Ditolak extends HasilPilih {
  const Ditolak();
}

/// Izin ditolak permanen: sistem tidak menampilkan dialog lagi, sehingga
/// pengguna harus mengubahnya sendiri di pengaturan aplikasi.
final class DitolakPermanen extends HasilPilih {
  const DitolakPermanen();
}

/// Layanan lokasi perangkat mati, walaupun izin aplikasi mungkin sudah ada.
final class LayananMati extends HasilPilih {
  const LayananMati();
}

/// Kegagalan lain, misalnya plugin melempar galat.
final class Galat extends HasilPilih {
  final String pesan;
  const Galat(this.pesan);
}

/// Pintu tunggal form ke fitur perangkat. Form tidak mengenal plugin;
/// pengujian mengganti antarmuka ini dengan fake.
abstract interface class PerangkatLampiran {
  Future<HasilPilih> pilih(SumberLampiran sumber);

  /// Membuka pengaturan yang relevan dengan [hasil] (pengaturan aplikasi
  /// untuk [DitolakPermanen], pengaturan lokasi untuk [LayananMati]).
  Future<void> bukaPengaturan(HasilPilih hasil);
}
