import 'package:material_ui/material_ui.dart';

import '../state/daftar_tugas_notifier.dart';
import 'detail_tugas_layar.dart';

/// Detail yang membaca state bersama berdasarkan ID, sehingga perubahan dan
/// penghapusan pada notifier langsung tercermin di sini.
class DetailBersamaLayar extends StatelessWidget {
  final DaftarTugasNotifier state;
  final int id;

  const DetailBersamaLayar({super.key, required this.state, required this.id});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, child) {
        for (final rekaman in state.daftar) {
          if (rekaman.id == id) return DetailTugasLayar(tugas: rekaman.tugas);
        }
        return Scaffold(
          appBar: AppBar(title: const Text('Detail tugas')),
          body: const Center(child: Text('Tugas sudah tidak ada.')),
        );
      },
    );
  }
}
