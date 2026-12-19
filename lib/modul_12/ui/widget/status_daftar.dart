import 'package:material_ui/material_ui.dart';

/// Indikator sibuk, pesan galat, dan keterangan daftar kosong.
class StatusDaftar extends StatelessWidget {
  final bool sibuk;
  final String? pesan;
  final bool kosong;

  const StatusDaftar({
    super.key,
    required this.sibuk,
    required this.pesan,
    required this.kosong,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (sibuk) const LinearProgressIndicator(),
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
}
