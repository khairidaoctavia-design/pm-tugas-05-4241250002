
import 'package:material_ui/material_ui.dart';

// TombolFavorit menggunakan StatefulWidget
// karena status favorit dapat berubah saat ditekan.

class TombolFavorit extends StatefulWidget {
  final String namaMenu;

  const TombolFavorit({
    super.key,
    required this.namaMenu,
  });

  @override
  State<TombolFavorit> createState() => _TombolFavoritState();
}

class _TombolFavoritState extends State<TombolFavorit> {
  bool _favorit = false;

  void _ubahFavorit() {
    setState(() {
      _favorit = !_favorit;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _favorit
              ? '${widget.namaMenu} ditambahkan ke favorit'
              : '${widget.namaMenu} dihapus dari favorit',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;

    return IconButton(
      tooltip: _favorit
          ? 'Hapus dari favorit'
          : 'Tambahkan ke favorit',
      onPressed: _ubahFavorit,
      icon: Icon(
        _favorit ? Icons.favorite : Icons.favorite_border,
        color: _favorit
            ? skema.primary
            : skema.onSurfaceVariant,
      ),
    );
  }
}
