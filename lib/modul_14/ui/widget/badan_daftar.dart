import 'package:material_ui/material_ui.dart';

import '../../model/rekaman_tugas.dart';
import '../../state/daftar_tugas_notifier.dart';
import 'bilah_aksi.dart';
import 'daftar_rekaman.dart';
import 'kaki_daftar.dart';
import 'progres_sinkron.dart';
import 'status_daftar.dart';

/// Isi layar daftar: keterangan sumber, aksi, status, daftar, dan kaki.
/// Semua data dibaca dari [state]; widget ini tidak menyimpan state.
class BadanDaftar extends StatelessWidget {
  final DaftarTugasNotifier state;
  final String sumber;
  final Stream<double> Function()? sinkron;
  final ValueChanged<RekamanTugas> onBuka;
  final VoidCallback? onGanggu;
  final VoidCallback? onKedaluwarsa;
  final VoidCallback? onKeluar;

  const BadanDaftar({
    super.key,
    required this.state,
    required this.sumber,
    required this.sinkron,
    required this.onBuka,
    this.onGanggu,
    this.onKedaluwarsa,
    this.onKeluar,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(padding: const EdgeInsets.all(12), child: Text(sumber)),
        BilahAksi(
          sibuk: state.sibuk,
          onMuatUlang: state.muat,
          onGanggu: onGanggu,
          onKedaluwarsa: onKedaluwarsa,
          onKeluar: onKeluar,
        ),
        if (sinkron != null) ProgresSinkron(mulai: sinkron!),
        StatusDaftar(
          sibuk: state.sibuk,
          pesan: state.pesan,
          kosong: state.daftar.isEmpty,
          dataLamaSejak: state.dataLamaSejak,
        ),
        Expanded(
          child: DaftarRekaman(
            daftar: state.daftar,
            sibuk: state.sibuk,
            onBuka: onBuka,
            onUbah: state.ubah,
            onHapus: state.hapus,
          ),
        ),
        if (state.daftar.isNotEmpty)
          KakiDaftar(
            adaLagi: state.adaLagi,
            memuatLagi: state.memuatLagi,
            pesan: state.pesanHalaman,
            onMuatLagi: state.muatLagi,
          ),
      ],
    );
  }
}
