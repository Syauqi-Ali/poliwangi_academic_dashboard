import 'package:material_ui/material_ui.dart';

/// Deretan tombol aksi di atas daftar.
class BilahAksi extends StatelessWidget {
  final bool sibuk;
  final VoidCallback onMuatUlang;

  /// Membuat server menjawab 503 pada permintaan berikutnya.
  final VoidCallback? onGanggu;

  /// Mengakhiri sesi di server agar permintaan berikutnya ditolak (401).
  final VoidCallback? onKedaluwarsa;

  /// Keluar dari sesi dan kembali ke form masuk.
  final VoidCallback? onKeluar;

  const BilahAksi({
    super.key,
    required this.sibuk,
    required this.onMuatUlang,
    this.onGanggu,
    this.onKedaluwarsa,
    this.onKeluar,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: [
        TextButton(
          onPressed: sibuk ? null : onMuatUlang,
          child: const Text('Muat ulang'),
        ),
        if (onGanggu != null)
          TextButton(
            onPressed: sibuk ? null : onGanggu,
            child: const Text('Simulasikan 503'),
          ),
        if (onKedaluwarsa != null)
          TextButton(
            onPressed: sibuk ? null : onKedaluwarsa,
            child: const Text('Akhiri sesi server'),
          ),
        if (onKeluar != null)
          TextButton(
            onPressed: sibuk ? null : onKeluar,
            child: const Text('Keluar'),
          ),
      ],
    );
  }
}
