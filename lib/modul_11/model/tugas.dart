/// Satu tugas kuliah.
///
/// Kelas ini immutable: status diubah dengan membuat objek baru, sehingga
/// layar yang memegang objek lama tidak berubah tanpa disadari.
class Tugas {
  final String judul;
  final bool selesai;
  final String? lampiran;

  const Tugas(this.judul, {this.selesai = false, this.lampiran});

  /// Mengembalikan salinan dengan status selesai yang berlawanan.
  Tugas ubahStatus() => Tugas(judul, selesai: !selesai, lampiran: lampiran);
}

/// Mengembalikan pesan galat, atau `null` jika [input] valid.
///
/// Spasi di tepi diabaikan agar judul yang hanya berisi spasi ditolak.
String? galatJudul(String input) =>
    input.trim().length < 4 ? 'Judul minimal 4 karakter.' : null;
