import 'package:material_ui/material_ui.dart';

import '../data/hasil_pilih.dart';
import '../data/simulasi_tugas.dart';
import '../model/tugas.dart';
import 'detail_tugas_layar.dart';
import 'form_tugas_layar.dart';
import 'widget/tampilan_tugas.dart';

/// Layar daftar yang mengelola keadaan pemuatan secara eksplisit.
class DaftarTugasLayar extends StatefulWidget {
  final PerangkatLampiran? perangkat;
  final PemuatTugas pemuat;

  const DaftarTugasLayar({
    super.key,
    this.perangkat,
    this.pemuat = muatSimulasi,
  });

  @override
  State<DaftarTugasLayar> createState() => _DaftarTugasLayarState();
}

class _DaftarTugasLayarState extends State<DaftarTugasLayar> {
  bool _memuat = false;
  bool _gagal = false;
  List<Tugas> _daftar = [];

  @override
  void initState() {
    super.initState();
    _muat(Skenario.berhasil);
  }

  Future<void> _muat(Skenario skenario) async {
    if (_memuat) return;
    setState(() {
      _memuat = true;
      _gagal = false;
    });
    try {
      final hasil = await widget.pemuat(skenario);
      if (!mounted) return;
      setState(() {
        _daftar = List.of(hasil);
        _memuat = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _memuat = false;
        _gagal = true;
      });
    }
  }

  Future<void> _tambah() async {
    final tugas = await Navigator.of(context).push<Tugas>(
      MaterialPageRoute(
        builder: (_) => FormTugasLayar(perangkat: widget.perangkat),
      ),
    );
    if (!mounted || tugas == null) return;
    setState(() {
      _daftar.add(tugas);
    });
  }

  void _ubah(int index) {
    setState(() => _daftar[index] = _daftar[index].ubahStatus());
  }

  void _buka(Tugas tugas) {
    Navigator.of(context).push<void>(
      MaterialPageRoute(builder: (_) => DetailTugasLayar(tugas: tugas)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TampilanTugas(
      memuat: _memuat,
      gagal: _gagal,
      daftar: _daftar,
      muat: _muat,
      tambah: _tambah,
      ubah: _ubah,
      buka: (index) => _buka(_daftar[index]),
    );
  }
}
