import 'package:material_ui/material_ui.dart';

import '../../data/hasil_pilih.dart';

/// Tombol pemilih lampiran beserta hasil dan penjelasan tiap keadaan.
///
/// Widget ini tidak menyimpan state: form pemiliknya yang mengatur
/// [memilih], [lampiran], dan [hasil].
class BagianLampiran extends StatelessWidget {
  final bool memilih;
  final String? lampiran;
  final HasilPilih? hasil;
  final ValueChanged<SumberLampiran> onPilih;
  final VoidCallback onHapus;
  final VoidCallback onPengaturan;

  const BagianLampiran({
    super.key,
    required this.memilih,
    required this.lampiran,
    required this.hasil,
    required this.onPilih,
    required this.onHapus,
    required this.onPengaturan,
  });

  // switch tanpa default: kompilator menolak jika ada keadaan yang lupa.
  static String? pesan(HasilPilih? hasil) => switch (hasil) {
    null => null,
    Berhasil() => 'Lampiran dipilih.',
    Dibatalkan() => 'Pemilihan dibatalkan.',
    Ditolak() => 'Izin ditolak. Ketuk lagi untuk meminta izin.',
    DitolakPermanen() => 'Izin ditolak permanen. Ubah di pengaturan aplikasi.',
    LayananMati() => 'Layanan lokasi mati. Aktifkan di pengaturan.',
    Galat(:final pesan) => pesan,
  };

  @override
  Widget build(BuildContext context) {
    final perluPengaturan = hasil is DitolakPermanen || hasil is LayananMati;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          children: [
            for (final sumber in SumberLampiran.values)
              OutlinedButton(
                onPressed: memilih ? null : () => onPilih(sumber),
                child: Text('Pilih ${sumber.name}'),
              ),
          ],
        ),
        if (lampiran != null) Text('Lampiran: $lampiran'),
        if (lampiran != null)
          TextButton(
            onPressed: memilih ? null : onHapus,
            child: const Text('Hapus lampiran'),
          ),
        if (pesan(hasil) != null) Text(pesan(hasil)!),
        if (perluPengaturan)
          TextButton(
            onPressed: onPengaturan,
            child: const Text('Buka pengaturan'),
          ),
      ],
    );
  }
}
