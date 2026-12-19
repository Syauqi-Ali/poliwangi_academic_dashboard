import 'package:material_ui/material_ui.dart';

import '../data/hasil_pilih.dart';
import '../data/repositori_tugas.dart';
import '../model/rekaman_tugas.dart';
import '../model/tugas.dart';
import '../state/daftar_tugas_notifier.dart';
import 'detail_bersama_layar.dart';
import 'form_tugas_layar.dart';
import 'widget/badan_daftar.dart';

/// Layar daftar yang menampilkan state dari [DaftarTugasNotifier].
class DaftarTugasLayar extends StatefulWidget {
  final RepositoriTugas repositori;

  /// Keterangan asal data, ditampilkan di atas daftar.
  final String sumber;

  /// Membuat server menjawab 503 pada permintaan berikutnya (pertemuan 13).
  final VoidCallback? ganggu;

  /// Mengakhiri sesi di server, untuk mencoba respons 401 (pertemuan 14).
  final VoidCallback? kedaluwarsa;

  /// Keluar dari sesi (pertemuan 14).
  final VoidCallback? keluar;

  /// Pintu ke fitur perangkat untuk form (pertemuan 06).
  final PerangkatLampiran? perangkat;

  /// Sumber aliran progres sinkronisasi (pertemuan 09).
  final Stream<double> Function()? sinkron;

  const DaftarTugasLayar({
    super.key,
    required this.repositori,
    required this.sumber,
    this.ganggu,
    this.kedaluwarsa,
    this.keluar,
    this.perangkat,
    this.sinkron,
  });

  @override
  State<DaftarTugasLayar> createState() => _DaftarTugasLayarState();
}

class _DaftarTugasLayarState extends State<DaftarTugasLayar> {
  late final DaftarTugasNotifier _notifier = DaftarTugasNotifier(
    widget.repositori,
  );

  @override
  void initState() {
    super.initState();
    _notifier.muat();
  }

  @override
  void dispose() {
    _notifier.dispose();
    super.dispose();
  }

  Future<void> _tambah() async {
    final hasil = await Navigator.of(context).push<Tugas>(
      MaterialPageRoute(
        builder: (_) => FormTugasLayar(perangkat: widget.perangkat),
      ),
    );
    if (mounted && hasil != null) await _notifier.tambah(hasil);
  }

  void _buka(RekamanTugas rekaman) {
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => DetailBersamaLayar(state: _notifier, id: rekaman.id),
      ),
    );
  }

  // Gangguan dipasang dulu, lalu permintaan baca memicu respons 503.
  void _ganggu() {
    widget.ganggu!();
    _notifier.muat();
  }

  void _kedaluwarsa() {
    widget.kedaluwarsa!();
    _notifier.muat();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _notifier,
      builder: (context, _) {
        final state = _notifier;
        return Scaffold(
          appBar: AppBar(title: const Text('Tugas Kuliah')),
          floatingActionButton: FloatingActionButton(
            tooltip: 'Tambah tugas',
            onPressed: state.sibuk ? null : _tambah,
            child: const Icon(Icons.add),
          ),
          body: BadanDaftar(
            state: state,
            sumber: widget.sumber,
            sinkron: widget.sinkron,
            onBuka: _buka,
            onGanggu: widget.ganggu == null ? null : _ganggu,
            onKedaluwarsa: widget.kedaluwarsa == null ? null : _kedaluwarsa,
            onKeluar: widget.keluar,
          ),
        );
      },
    );
  }
}
