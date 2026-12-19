import 'package:material_ui/material_ui.dart';

/// Kaki daftar untuk pagination: tombol Muat lagi, indikator memuat,
/// pesan galat dengan Coba lagi, atau keterangan akhir daftar.
class KakiDaftar extends StatelessWidget {
  final bool adaLagi;
  final bool memuatLagi;
  final String? pesan;
  final VoidCallback onMuatLagi;

  const KakiDaftar({
    super.key,
    required this.adaLagi,
    required this.memuatLagi,
    required this.pesan,
    required this.onMuatLagi,
  });

  @override
  Widget build(BuildContext context) {
    if (memuatLagi) {
      return const Padding(
        padding: EdgeInsets.all(12),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (pesan != null) {
      return Column(
        children: [
          Text(pesan!, key: const Key('pesan-halaman')),
          TextButton(onPressed: onMuatLagi, child: const Text('Coba lagi')),
        ],
      );
    }
    if (adaLagi) {
      return TextButton(onPressed: onMuatLagi, child: const Text('Muat lagi'));
    }
    return const Padding(
      padding: EdgeInsets.all(12),
      child: Center(child: Text('Semua tugas sudah dimuat.')),
    );
  }
}
