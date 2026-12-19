import 'package:material_ui/material_ui.dart';

/// Menyusun [children] dalam satu kolom pada layar sempit dan dua kolom pada
/// layar lebar (600 dp ke atas).
class KisiKartu extends StatelessWidget {
  final List<Widget> children;

  const KisiKartu({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    // LayoutBuilder dipakai karena lebar yang tersedia, bukan lebar layar,
    // yang menentukan jumlah kolom.
    return LayoutBuilder(
      builder: (context, batas) {
        const jarak = 12.0;
        final jumlahKolom = batas.maxWidth >= 600 ? 2 : 1;
        final lebarKartu =
            (batas.maxWidth - jarak * (jumlahKolom - 1)) / jumlahKolom;
        return SingleChildScrollView(
          child: Wrap(
            spacing: jarak,
            runSpacing: jarak,
            children: [
              for (final kartu in children)
                SizedBox(width: lebarKartu, child: kartu),
            ],
          ),
        );
      },
    );
  }
}
