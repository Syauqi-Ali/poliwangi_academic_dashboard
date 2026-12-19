import 'package:material_ui/material_ui.dart';

import 'data/perangkat_nyata.dart';
import 'ui/daftar_tugas_layar.dart';

// Perangkat disuntikkan dari luar, sehingga daftar dan form tidak perlu
// mengetahui plugin yang dipakai.
void main() {
  runApp(
    const MaterialApp(home: DaftarTugasLayar(perangkat: PerangkatNyata())),
  );
}