import 'package:material_ui/material_ui.dart';
import 'package:poliwangi_academic_dashboard/modul_12/data/perangkat_nyata.dart';
import 'package:poliwangi_academic_dashboard/modul_12/data/repositori_lokal.dart';
import 'package:poliwangi_academic_dashboard/modul_12/data/service_lokal.dart';
import 'package:poliwangi_academic_dashboard/modul_12/data/sinkron_simulasi.dart';
import 'package:poliwangi_academic_dashboard/modul_12/ui/daftar_tugas_layar.dart';

void main() {
  runApp(
    MaterialApp(
      home: DaftarTugasLayar(
        repositori: RepositoriLokal(ServiceLokalPreferensi()),
        sumber: 'Sumber: penyimpanan lokal',
        perangkat: const PerangkatNyata(),
        sinkron: sinkronSimulasi,
      ),
    ),
  );
}
