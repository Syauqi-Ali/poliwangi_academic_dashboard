import 'package:material_ui/material_ui.dart';

import '../data/hasil_pilih.dart';
import '../data/simulasi_tugas.dart';
import '../model/tugas.dart';
import '../state/daftar_tugas_notifier.dart';
import 'detail_bersama_layar.dart';
import 'form_tugas_layar.dart';
import 'widget/tampilan_tugas.dart';

/// Layar daftar yang membaca [DaftarTugasNotifier].
class DaftarTugasLayar extends StatefulWidget {
  /// Sumber data. Pertemuan 11 menggantinya dengan repositori.
  final Future<List<Tugas>> Function(Skenario) ambil;

  final PerangkatLampiran? perangkat;

  const DaftarTugasLayar({super.key, required this.ambil, this.perangkat});

  @override
  State<DaftarTugasLayar> createState() => _DaftarTugasLayarState();
}

class _DaftarTugasLayarState extends State<DaftarTugasLayar> {
  late final DaftarTugasNotifier _state;

  @override
  void initState() {
    super.initState();
    _state = DaftarTugasNotifier(widget.ambil)..muat(Skenario.berhasil);
  }

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  Future<void> _tambah() async {
    final tugas = await Navigator.of(context).push<Tugas>(
      MaterialPageRoute(
        builder: (_) => FormTugasLayar(perangkat: widget.perangkat),
      ),
    );
    if (mounted && tugas != null) _state.tambah(tugas);
  }

  void _buka(int index) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => DetailBersamaLayar(state: _state, index: index),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _state,
      builder: (context, child) => TampilanTugas(
        memuat: _state.memuat,
        gagal: _state.gagal,
        daftar: _state.daftar,
        muat: _state.muat,
        tambah: _tambah,
        ubah: _state.ubah,
        buka: _buka,
      ),
    );
  }
}
