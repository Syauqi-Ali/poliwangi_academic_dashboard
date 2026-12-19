import 'package:material_ui/material_ui.dart';

import '../model/tugas.dart';

/// Layar baca-saja yang menampilkan satu tugas.
class DetailTugasLayar extends StatelessWidget {
  final Tugas tugas;

  const DetailTugasLayar({super.key, required this.tugas});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail tugas')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(tugas.judul, style: Theme.of(context).textTheme.titleLarge),
          Text(tugas.selesai ? 'Selesai' : 'Belum selesai'),
          if (tugas.lampiran != null) Text('Lampiran: ${tugas.lampiran}'),
        ],
      ),
    );
  }
}
