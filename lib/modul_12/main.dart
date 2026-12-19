import 'package:material_ui/material_ui.dart';

import 'data/perangkat_nyata.dart';
import 'data/repositori_lokal.dart';
import 'data/service_lokal.dart';
import 'data/sinkron_simulasi.dart';
import 'ui/daftar_tugas_layar.dart';

// SharedPreferencesAsync tidak perlu diinisialisasi sebelum runApp, jadi
// main() tidak lagi async seperti pada versi getInstance().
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
