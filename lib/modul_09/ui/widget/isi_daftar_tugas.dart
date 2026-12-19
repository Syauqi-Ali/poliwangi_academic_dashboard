import 'package:material_ui/material_ui.dart';

import '../../data/simulasi_tugas.dart';
import '../../model/tugas.dart';
import 'kartu_tugas.dart';
import 'kisi_kartu.dart';

/// Memilih satu dari empat keadaan: memuat, gagal, kosong, atau berisi.
///
/// Urutan pemeriksaan penting: galat diperiksa sebelum daftar kosong supaya
/// kegagalan tidak tampil sebagai "belum ada tugas".
class IsiDaftarTugas extends StatelessWidget {
  final bool memuat;
  final bool gagal;
  final List<Tugas> daftar;
  final ValueChanged<Skenario> muat;
  final ValueChanged<int> ubah;
  final ValueChanged<int> buka;

  const IsiDaftarTugas({
    super.key,
    required this.memuat,
    required this.gagal,
    required this.daftar,
    required this.muat,
    required this.ubah,
    required this.buka,
  });

  @override
  Widget build(BuildContext context) {
    if (memuat) {
      return const Center(child: CircularProgressIndicator());
    }
    if (gagal) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Data tidak dapat dimuat.'),
            TextButton(
              onPressed: () => muat(Skenario.berhasil),
              child: const Text('Coba lagi'),
            ),
          ],
        ),
      );
    }
    if (daftar.isEmpty) {
      return const Center(child: Text('Belum ada tugas.'));
    }
    return KisiKartu(
      children: [
        for (final (index, tugas) in daftar.indexed)
          KartuTugas(
            tugas: tugas,
            onUbah: () => ubah(index),
            onBuka: () => buka(index),
          ),
      ],
    );
  }
}
