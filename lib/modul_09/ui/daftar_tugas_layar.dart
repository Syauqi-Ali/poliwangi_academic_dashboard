import 'package:material_ui/material_ui.dart';

import '../data/hasil_pilih.dart';
import '../data/simulasi_tugas.dart';
import '../model/tugas.dart';
import 'detail_tugas_layar.dart';
import 'form_tugas_layar.dart';
import 'widget/tampilan_tugas.dart';

/// Layar daftar yang membaca data secara asinkron dengan [FutureBuilder].
class DaftarTugasLayar extends StatefulWidget {
  final PerangkatLampiran? perangkat;

  const DaftarTugasLayar({super.key, this.perangkat});

  @override
  State<DaftarTugasLayar> createState() => _DaftarTugasLayarState();
}

class _DaftarTugasLayarState extends State<DaftarTugasLayar> {
  // Satu referensi Future disimpan di State. Jika Future dibuat di build(),
  // setiap pembangunan ulang akan memulai permintaan baru.
  late Future<List<Tugas>> _hasil;
  List<Tugas>? _daftarKerja;

  @override
  void initState() {
    super.initState();
    _hasil = _baca(Skenario.berhasil);
  }

  Future<List<Tugas>> _baca(Skenario skenario) async {
    final hasil = await muatSimulasi(skenario);
    if (!mounted || skenario != Skenario.berhasil) return hasil;
    // Daftar kerja tetap tersedia setelah mencoba kosong atau gagal.
    return _daftarKerja ??= List.of(hasil);
  }

  void _muat(Skenario skenario) {
    final permintaan = _baca(skenario);
    setState(() {
      _hasil = permintaan;
    });
  }

  Future<void> _tambah() async {
    final tugas = await Navigator.of(context).push<Tugas>(
      MaterialPageRoute(
        builder: (_) => FormTugasLayar(perangkat: widget.perangkat),
      ),
    );
    if (!mounted || tugas == null) return;
    setState(() {
      final daftar = (_daftarKerja ??= []);
      daftar.add(tugas);
      _hasil = Future.value(daftar);
    });
  }

  void _ubah(int index) {
    final daftar = _daftarKerja!;
    setState(() => daftar[index] = daftar[index].ubahStatus());
  }

  void _buka(Tugas tugas) {
    Navigator.of(context).push<void>(
      MaterialPageRoute(builder: (_) => DetailTugasLayar(tugas: tugas)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Tugas>>(
      future: _hasil,
      builder: (context, snapshot) => TampilanTugas(
        memuat: snapshot.connectionState == ConnectionState.waiting,
        gagal: snapshot.hasError,
        daftar: snapshot.data ?? const [],
        muat: _muat,
        tambah: _tambah,
        ubah: _ubah,
        buka: (index) => _buka(snapshot.data![index]),
      ),
    );
  }
}
