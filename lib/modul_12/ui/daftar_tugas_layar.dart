import 'package:material_ui/material_ui.dart';

import '../data/hasil_pilih.dart';
import '../data/repositori_tugas.dart';
import '../model/rekaman_tugas.dart';
import '../model/tugas.dart';
import '../state/daftar_tugas_notifier.dart';
import 'detail_bersama_layar.dart';
import 'form_tugas_layar.dart';
import 'widget/bilah_aksi.dart';
import 'widget/daftar_rekaman.dart';
import 'widget/progres_sinkron.dart';
import 'widget/status_daftar.dart';

/// Layar daftar yang menampilkan state dari [DaftarTugasNotifier].
class DaftarTugasLayar extends StatefulWidget {
  final RepositoriTugas repositori;

  /// Keterangan asal data, ditampilkan di atas daftar.
  final String sumber;

  /// Pintu ke fitur perangkat untuk form (pertemuan 06).
  final PerangkatLampiran? perangkat;

  /// Sumber aliran progres sinkronisasi (pertemuan 09).
  final Stream<double> Function()? sinkron;

  const DaftarTugasLayar({
    super.key,
    required this.repositori,
    required this.sumber,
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
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(widget.sumber),
              ),
              BilahAksi(sibuk: state.sibuk, onMuatUlang: state.muat),
              if (widget.sinkron != null)
                ProgresSinkron(mulai: widget.sinkron!),
              StatusDaftar(
                sibuk: state.sibuk,
                pesan: state.pesan,
                kosong: state.daftar.isEmpty,
              ),
              Expanded(
                child: DaftarRekaman(
                  daftar: state.daftar,
                  sibuk: state.sibuk,
                  onBuka: _buka,
                  onUbah: state.ubah,
                  onHapus: state.hapus,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
