import 'package:material_ui/material_ui.dart';

import 'data/perangkat_nyata.dart';
import 'data/repositori_memori.dart';
import 'data/repositori_tugas.dart';
import 'data/service_tugas.dart';
import 'ui/daftar_tugas_layar.dart';

ServiceTugas pilihService(String sumber) => switch (sumber) {
  'tiga' => const ServiceTiga(),
  'fixture' => const ServiceFixture(),
  _ => const ServiceSimulasi(),
};

void main() {
  const sumber = String.fromEnvironment('SUMBER');
  final RepositoriTugas repositori = RepositoriMemori(pilihService(sumber));

  runApp(
    MaterialApp(
      home: DaftarTugasLayar(
        ambil: repositori.ambil,
        perangkat: const PerangkatNyata(),
      ),
    ),
  );
}
