/// Satu halaman hasil baca. [adaLagi] benar jika masih ada halaman berikutnya.
///
/// [dariCache] terisi (waktu penyimpanan) jika isinya data lama dari cache
/// karena sumber utama tidak dapat dihubungi.
class Halaman<T> {
  final List<T> isi;
  final bool adaLagi;
  final DateTime? dariCache;

  const Halaman(this.isi, {required this.adaLagi, this.dariCache});
}
