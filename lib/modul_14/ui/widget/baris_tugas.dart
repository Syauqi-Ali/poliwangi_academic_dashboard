import 'package:material_ui/material_ui.dart';

import '../../model/tugas.dart';

/// Satu baris tugas: checkbox di kiri, tombol hapus di kanan.
///
/// Saat [sibuk], semua aksi dinonaktifkan agar dua operasi tidak berjalan
/// bersamaan.
class BarisTugas extends StatelessWidget {
  final Tugas tugas;
  final bool sibuk;
  final VoidCallback onBuka;
  final VoidCallback onUbah;
  final VoidCallback onHapus;

  const BarisTugas({
    super.key,
    required this.tugas,
    required this.sibuk,
    required this.onBuka,
    required this.onUbah,
    required this.onHapus,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(tugas.judul),
      subtitle: Text(tugas.selesai ? 'Selesai' : 'Belum selesai'),
      onTap: onBuka,
      leading: Checkbox(
        value: tugas.selesai,
        onChanged: sibuk ? null : (_) => onUbah(),
      ),
      trailing: IconButton(
        tooltip: 'Hapus ${tugas.judul}',
        onPressed: sibuk ? null : onHapus,
        icon: const Icon(Icons.delete_outline),
      ),
    );
  }
}
