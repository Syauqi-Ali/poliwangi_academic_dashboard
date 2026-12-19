import 'package:material_ui/material_ui.dart';

import 'data/repositori_memori.dart';
import 'data/repositori_tugas.dart';
import 'data/service_tugas.dart';
import 'data/perangkat_nyata.dart';
import 'ui/daftar_tugas_layar.dart';

void main() {
  // Pilihan sumber dibuat di satu tempat. Jalankan dengan
  // --dart-define=FIXTURE=true untuk memakai data tetap.
  const pakaiFixture = bool.fromEnvironment('FIXTURE');
  final ServiceTugas service = pakaiFixture
      ? const ServiceFixture()
      : const ServiceSimulasi();
  final RepositoriTugas repositori = RepositoriMemori(service);

  // DaftarTugasLayar menerima fungsi ambil sebagai port pembacaan data.
  runApp(
    MaterialApp(
      home: DaftarTugasLayar(
        ambil: repositori.ambil,
        perangkat: const PerangkatNyata(),
      ),
    ),
  );
}
