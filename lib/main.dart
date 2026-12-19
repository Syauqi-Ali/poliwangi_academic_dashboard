import 'package:material_ui/material_ui.dart';
import 'package:poliwangi_academic_dashboard/modul_11/data/perangkat_nyata.dart';
import 'package:poliwangi_academic_dashboard/modul_11/data/repositori_memori.dart';
import 'package:poliwangi_academic_dashboard/modul_11/data/repositori_tugas.dart';
import 'package:poliwangi_academic_dashboard/modul_11/data/service_tugas.dart';
import 'package:poliwangi_academic_dashboard/modul_11/ui/daftar_tugas_layar.dart';

ServiceTugas pilihService(String sumber) => switch (sumber) {
  'tiga' => const ServiceTiga(),
  'fixture' => const ServiceFixture(),
  _ => const ServiceSimulasi(),
};

void main() {
  const sumber = String.fromEnvironment('SUMBER');
  final service = pilihService(sumber);
  final RepositoriTugas repositori = RepositoriMemori(service);

  runApp(
    MaterialApp(
      home: DaftarTugasLayar(
        ambil: repositori.ambil,
        perangkat: const PerangkatNyata(),
      ),
    ),
  );
}
