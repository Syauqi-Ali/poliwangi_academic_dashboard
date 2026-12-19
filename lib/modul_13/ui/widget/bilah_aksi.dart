import 'package:material_ui/material_ui.dart';

/// Deretan tombol aksi di atas daftar.
class BilahAksi extends StatelessWidget {
  final bool sibuk;
  final VoidCallback onMuatUlang;

  /// Membuat server menjawab 503 pada permintaan berikutnya.
  final VoidCallback? onGanggu;

  const BilahAksi({
    super.key,
    required this.sibuk,
    required this.onMuatUlang,
    this.onGanggu,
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
      ],
    );
  }
}
