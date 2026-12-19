import 'package:material_ui/material_ui.dart';

/// Deretan tombol aksi di atas daftar.
class BilahAksi extends StatelessWidget {
  final bool sibuk;
  final VoidCallback onMuatUlang;

  const BilahAksi({super.key, required this.sibuk, required this.onMuatUlang});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: [
        TextButton(
          onPressed: sibuk ? null : onMuatUlang,
          child: const Text('Muat ulang'),
        ),
      ],
    );
  }
}
