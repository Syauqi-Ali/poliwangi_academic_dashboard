import 'package:material_ui/material_ui.dart';

import '../../model/tugas.dart';

/// Kartu satu tugas: ketuk untuk membuka detail, centang untuk mengubah
/// status.
class KartuTugas extends StatelessWidget {
  final Tugas tugas;
  final VoidCallback onUbah;
  final VoidCallback onBuka;

  const KartuTugas({
    super.key,
    required this.tugas,
    required this.onUbah,
    required this.onBuka,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: ListTile(
        title: Text(tugas.judul),
        subtitle: Text(tugas.selesai ? 'Selesai' : 'Belum selesai'),
        onTap: onBuka,
        trailing: Checkbox(
          value: tugas.selesai,
          onChanged: (_) => onUbah(),
          semanticLabel: 'Status ${tugas.judul}',
        ),
      ),
    );
  }
}
