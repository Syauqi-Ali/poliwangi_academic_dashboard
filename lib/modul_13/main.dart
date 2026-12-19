import 'package:material_ui/material_ui.dart';

import 'data/perangkat_nyata.dart';
import 'data/repositori_api.dart';
import 'data/repositori_cache.dart';
import 'data/server_latihan.dart';
import 'data/service_lokal.dart';
import 'data/service_tugas_api.dart';
import 'data/sinkron_simulasi.dart';
import 'ui/daftar_tugas_layar.dart';

void main() {
  final server = ServerLatihan(tugasTambahan: 10);
  const gunakanCache = bool.fromEnvironment('LATIHAN_CACHE');
  final api = RepositoriApi(ServiceTugasApi(server.buatClient()));
  final repositori = gunakanCache
      ? RepositoriCache(api, ServiceLokalPreferensi())
      : api;
  runApp(
    MaterialApp(
      home: DaftarTugasLayar(
        repositori: repositori,
        sumber: 'Sumber: server HTTP tiruan',
        ganggu: server.gangguBerikut,
        perangkat: const PerangkatNyata(),
        sinkron: sinkronSimulasi,
      ),
    ),
  );
}
