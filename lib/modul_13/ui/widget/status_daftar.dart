import 'package:material_ui/material_ui.dart';

/// Indikator sibuk, pesan galat, dan keterangan daftar kosong.
class StatusDaftar extends StatelessWidget {
  final bool sibuk;
  final String? pesan;
  final bool kosong;

  /// Waktu cache jika yang tampil adalah data lama (pertemuan 13).
  final DateTime? dataLamaSejak;

  const StatusDaftar({
    super.key,
    required this.sibuk,
    required this.pesan,
    required this.kosong,
    this.dataLamaSejak,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (sibuk) const LinearProgressIndicator(),
        if (dataLamaSejak != null)
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              'Data lama (disimpan ${_jam(dataLamaSejak!)}). '
              'Server tidak dapat dihubungi.',
              key: const Key('data-lama'),
            ),
          ),
        if (pesan != null)
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(pesan!, key: const Key('pesan-data')),
          ),
        if (!sibuk && pesan == null && kosong)
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text('Belum ada tugas.'),
          ),
      ],
    );
  }

  static String _jam(DateTime w) =>
      '${w.hour.toString().padLeft(2, '0')}:${w.minute.toString().padLeft(2, '0')}';
}
