import 'package:material_ui/material_ui.dart';

import '../../data/simulasi_tugas.dart';
import '../../data/sinkron_simulasi.dart';
import '../../model/tugas.dart';
import 'isi_daftar_tugas.dart';
import 'progres_sinkron.dart';

/// Kerangka layar daftar: bilah judul, tombol skenario, dan isi daftar.
///
/// Widget ini tidak menyimpan state; keadaan dikirim dari luar sehingga
/// pertemuan 10 dapat memakainya ulang dengan sumber state yang berbeda.
class TampilanTugas extends StatelessWidget {
  final bool memuat;
  final bool gagal;
  final List<Tugas> daftar;
  final ValueChanged<Skenario> muat;
  final VoidCallback tambah;
  final ValueChanged<int> ubah;
  final ValueChanged<int> buka;

  const TampilanTugas({
    super.key,
    required this.memuat,
    required this.gagal,
    required this.daftar,
    required this.muat,
    required this.tambah,
    required this.ubah,
    required this.buka,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tugas Kuliah')),
      floatingActionButton: FloatingActionButton(
        onPressed: memuat || gagal ? null : tambah,
        tooltip: 'Tambah tugas',
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Wrap(
              spacing: 8,
              children: [
                for (final skenario in Skenario.values)
                  OutlinedButton(
                    onPressed: memuat ? null : () => muat(skenario),
                    child: Text(skenario.name),
                  ),
              ],
            ),
            // Aliran terpisah dari Future daftar di atas.
            const ProgresSinkron(mulai: sinkronSimulasi),
            Expanded(
              child: IsiDaftarTugas(
                memuat: memuat,
                gagal: gagal,
                daftar: daftar,
                muat: muat,
                ubah: ubah,
                buka: buka,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
