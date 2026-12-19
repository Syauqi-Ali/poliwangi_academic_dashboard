import 'package:material_ui/material_ui.dart';

import '../../model/rekaman_tugas.dart';
import 'baris_tugas.dart';

/// Daftar baris tugas. Aksi dikirim ke luar sebagai callback, sehingga
/// widget ini tidak mengenal repositori.
class DaftarRekaman extends StatelessWidget {
  final List<RekamanTugas> daftar;
  final bool sibuk;
  final ValueChanged<RekamanTugas> onBuka;
  final ValueChanged<RekamanTugas> onUbah;
  final ValueChanged<int> onHapus;

  const DaftarRekaman({
    super.key,
    required this.daftar,
    required this.sibuk,
    required this.onBuka,
    required this.onUbah,
    required this.onHapus,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: daftar.length,
      itemBuilder: (context, index) {
        final item = daftar[index];
        return BarisTugas(
          // Key berbasis ID menjaga baris yang benar saat daftar berubah.
          key: ValueKey(item.id),
          tugas: item.tugas,
          sibuk: sibuk,
          onBuka: () => onBuka(item),
          onUbah: () => onUbah(RekamanTugas(item.id, item.tugas.ubahStatus())),
          onHapus: () => onHapus(item.id),
        );
      },
    );
  }
}
