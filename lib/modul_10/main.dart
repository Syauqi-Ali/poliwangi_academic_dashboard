import 'package:material_ui/material_ui.dart';

import 'data/simulasi_tugas.dart';
import 'data/perangkat_nyata.dart';
import 'ui/daftar_tugas_layar.dart';

void main() {
  runApp(
    const MaterialApp(
      home: DaftarTugasLayar(ambil: muatSimulasi, perangkat: PerangkatNyata()),
    ),
  );
}
