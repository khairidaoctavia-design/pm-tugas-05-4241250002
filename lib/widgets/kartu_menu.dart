
import 'package:material_ui/material_ui.dart';
import 'tombol_favorit.dart';

// KartuMenu menggunakan StatelessWidget
// karena data menu berasal dari parameter.

class KartuMenu extends StatelessWidget {
  final String nama;
  final String harga;
  final String kategori;
  final String gambar;

  const KartuMenu({
    super.key,
    required this.nama,
    required this.harga,
    required this.kategori,
    required this.gambar,
  });

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final skema = Theme.of(context).colorScheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gambar menu
          Image.network(
            gambar,
            height: 155,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return SizedBox(
                height: 155,
                child: Center(
                  child: Icon(
                    Icons.restaurant,
                    size: 48,
                    color: skema.primary,
                  ),
                ),
              );
            },
          ),

          // Informasi menu
          ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 6,
            ),
            title: Text(
              nama,
              style: teks.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Chip(
                    label: Text(kategori),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    harga,
                    style: teks.titleSmall?.copyWith(
                      color: skema.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            trailing: TombolFavorit(namaMenu: nama),
          ),
        ],
      ),
    );
  }
}
