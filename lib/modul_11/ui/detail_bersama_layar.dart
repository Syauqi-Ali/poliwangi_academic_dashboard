import 'package:material_ui/material_ui.dart';

import '../state/daftar_tugas_notifier.dart';

/// Detail yang membaca state bersama, sehingga centang di sini langsung
/// terlihat pada daftar saat kembali.
class DetailBersamaLayar extends StatelessWidget {
  final DaftarTugasNotifier state;
  final int index;

  const DetailBersamaLayar({
    super.key,
    required this.state,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, child) {
        final tugas = state.daftar[index];
        return Scaffold(
          appBar: AppBar(title: const Text('Detail tugas')),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              CheckboxListTile(
                title: Text(tugas.judul),
                value: tugas.selesai,
                onChanged: (_) => state.ubah(index),
              ),
              if (tugas.lampiran != null) Text('Lampiran: ${tugas.lampiran}'),
            ],
          ),
        );
      },
    );
  }
}
