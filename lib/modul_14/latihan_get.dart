import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';

import 'data/repositori_api.dart';
import 'data/server_latihan.dart';
import 'data/service_tugas_api.dart';
import 'model/rekaman_tugas.dart';

void main() => runApp(const MaterialApp(home: LatihanGet()));

class LatihanGet extends StatefulWidget {
  const LatihanGet({super.key});

  @override
  State<LatihanGet> createState() => _LatihanGetState();
}

class _LatihanGetState extends State<LatihanGet> {
  final _server = ServerLatihan();
  late final _client = _server.buatClient();
  late final _repo = RepositoriApi(ServiceTugasApi(_client));
  final _clientKosong = MockClient((_) async => http.Response('[]', 200));
  late final _repoKosong = RepositoriApi(ServiceTugasApi(_clientKosong));
  late Future<List<RekamanTugas>> _hasil = _repo.baca();

  void _muat(Future<List<RekamanTugas>> hasil) {
    setState(() {
      _hasil = hasil;
    });
  }

  @override
  void dispose() {
    _client.close();
    _clientKosong.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Latihan GET /tugas')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FutureBuilder(
          future: _hasil,
          builder: (context, snapshot) {
            final memuat = snapshot.connectionState != ConnectionState.done;
            final tugas = snapshot.data ?? [];
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  children: [
                    TextButton(
                      onPressed: memuat ? null : () => _muat(_repo.baca()),
                      child: const Text('Muat ulang'),
                    ),
                    TextButton(
                      onPressed: memuat
                          ? null
                          : () => _muat(_repoKosong.baca()),
                      child: const Text('Simulasikan kosong'),
                    ),
                    TextButton(
                      onPressed: memuat
                          ? null
                          : () {
                              _server.gangguBerikut();
                              _muat(_repo.baca());
                            },
                      child: const Text('Simulasikan 503'),
                    ),
                  ],
                ),
                if (memuat)
                  const LinearProgressIndicator()
                else if (snapshot.hasError)
                  Text(snapshot.error.toString())
                else if (tugas.isEmpty)
                  const Text('Belum ada tugas.')
                else
                  Expanded(
                    child: ListView(
                      children: [
                        for (final item in tugas)
                          ListTile(title: Text(item.tugas.judul)),
                      ],
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
