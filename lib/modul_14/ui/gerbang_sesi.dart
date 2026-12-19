import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';

import '../data/perangkat_nyata.dart';
import '../data/repositori_api.dart';
import '../data/repositori_cache.dart';
import '../data/server_latihan.dart';
import '../data/service_aman.dart';
import '../data/service_lokal.dart';
import '../data/service_tugas_api.dart';
import '../data/sinkron_simulasi.dart';
import '../sesi/sesi_notifier.dart';
import 'daftar_tugas_layar.dart';
import 'masuk_layar.dart';

const _pesan401 = 'Sesi berakhir (401). Silakan masuk kembali.';

/// Memutuskan layar mana yang tampil: pemulihan sesi, form masuk, atau
/// daftar tugas. Parameter opsional ada agar pengujian dapat menyuntikkan
/// fake; aplikasi sungguhan memakai nilai bawaannya.
class GerbangSesi extends StatefulWidget {
  final ServiceAman? aman;
  final ServiceLokal? lokal;
  final ServerLatihan? server;

  const GerbangSesi({super.key, this.aman, this.lokal, this.server});

  @override
  State<GerbangSesi> createState() => _GerbangSesiState();
}

class _GerbangSesiState extends State<GerbangSesi> {
  late final _server =
      widget.server ?? ServerLatihan(wajibSesi: true, tugasTambahan: 10);
  late final ServiceLokal _lokal = widget.lokal ?? ServiceLokalPreferensi();
  final _nama = TextEditingController();
  final _sandi = TextEditingController();
  late final http.Client _client = _server.buatClient();
  late final SesiNotifier _sesi = SesiNotifier(
    (nama, sandi) => ServiceTugasApi(_client).masuk(nama, sandi),
    _server.akhiriSesi,
    widget.aman ?? const ServiceAmanPlatform(),
  );

  @override
  void initState() {
    super.initState();
    _sesi.pulihkan();
  }

  @override
  void dispose() {
    _sesi.dispose();
    _client.close();
    _nama.dispose();
    _sandi.dispose();
    super.dispose();
  }

  Future<void> _masuk() async {
    await _sesi.masuk(_nama.text.trim(), _sandi.text);
    // Sandi tidak perlu disimpan di controller setelah dipakai.
    if (mounted && _sesi.token != null) _sandi.clear();
  }

  // Cache berisi data pengguna, jadi ikut dibuang saat sesi berakhir.
  void _akhiri(String pesan) {
    _lokal.hapus(RepositoriCache.kunci);
    _sesi.akhiri(pesan);
  }

  Widget _daftar(String token) => DaftarTugasLayar(
    repositori: RepositoriCache(
      RepositoriApi(
        ServiceTugasApi(
          _client,
          token: token,
          sesiDitolak: () => _akhiri(_pesan401),
        ),
      ),
      _lokal,
    ),
    sumber: 'Sesi aktif · server latihan',
    ganggu: _server.gangguBerikut,
    kedaluwarsa: _server.akhiriSesi,
    keluar: () => _akhiri('Anda sudah keluar.'),
    perangkat: const PerangkatNyata(),
    sinkron: sinkronSimulasi,
  );

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _sesi,
      builder: (context, child) {
        if (_sesi.memulihkan) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final token = _sesi.token;
        if (token != null) return _daftar(token);
        return MasukLayar(
          nama: _nama,
          sandi: _sandi,
          memuat: _sesi.memuat,
          pesan: _sesi.pesan,
          onMasuk: _masuk,
        );
      },
    );
  }
}
