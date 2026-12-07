
import 'package:material_ui/material_ui.dart';
import 'widgets/kartu_menu.dart';

// ==================================================
// 1. PROGRAM UTAMA
// ==================================================

void main() {
  runApp(const DapurMamakApp());
}

// ==================================================
// 2. APLIKASI UTAMA - STATEFUL WIDGET
// ==================================================

class DapurMamakApp extends StatefulWidget {
  const DapurMamakApp({super.key});

  @override
  State<DapurMamakApp> createState() => _DapurMamakAppState();
}

class _DapurMamakAppState extends State<DapurMamakApp> {
  bool _modeGelap = false;

  void _ubahTema() {
    setState(() {
      _modeGelap = !_modeGelap;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dapur Mamak Medan',
      debugShowCheckedModeBanner: false,

      // Tema terang Material Design 3
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB85C38),
        ),
      ),

      // Tema gelap Material Design 3
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB85C38),
          brightness: Brightness.dark,
        ),
      ),

      themeMode: _modeGelap
          ? ThemeMode.dark
          : ThemeMode.light,

      home: HalamanMenu(
        onToggleTheme: _ubahTema,
        modeGelap: _modeGelap,
      ),
    );
  }
}

// ==================================================
// 3. HALAMAN UTAMA - STATELESS WIDGET
// ==================================================

class HalamanMenu extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final bool modeGelap;

  const HalamanMenu({
    super.key,
    required this.onToggleTheme,
    required this.modeGelap,
  });

  void _tampilkanPesan(
    BuildContext context,
    String pesan,
  ) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(pesan),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final skema = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Dapur Mamak Medan',
        ),
        centerTitle: false,
        actions: [
          // IconButton untuk mengganti tema
          IconButton(
            tooltip: 'Ganti tema',
            onPressed: onToggleTheme,
            icon: Icon(
              modeGelap
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ======================================
            // A. IDENTITAS UMKM
            // ======================================

            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.network(
                'https://images.unsplash.com/photo-1555939594-58d7cb561ad1',
                width: double.infinity,
                height: 190,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return SizedBox(
                    height: 190,
                    child: Center(
                      child: Icon(
                        Icons.restaurant,
                        size: 60,
                        color: skema.primary,
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 18),

            Text(
              'Dapur Mamak Medan',
              style: teks.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Nikmati kelezatan kuliner khas Medan '
              'dengan cita rasa rumahan yang autentik. '
              'Dibuat dari bahan pilihan dan disajikan '
              'dengan penuh kehangatan.',
              style: teks.bodyMedium,
            ),

            const SizedBox(height: 12),

            Wrap(
              spacing: 8,
              children: const [
                Chip(label: Text('Kuliner Medan')),
                Chip(label: Text('Masakan Rumahan')),
                Chip(label: Text('Halal')),
              ],
            ),

            const SizedBox(height: 24),

            // ======================================
            // B. INFORMASI KONTAK
            // ======================================

            Text(
              'Informasi Usaha',
              style: teks.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Card(
              child: Column(
                children: [
                  const ListTile(
                    leading: Icon(Icons.location_on_outlined),
                    title: Text('Alamat'),
                    subtitle: Text(
                      'Jl. Medan Kota, Medan, Sumatera Utara',
                    ),
                  ),

                  const Divider(height: 1),

                  const ListTile(
                    leading: Icon(Icons.phone_outlined),
                    title: Text('Nomor Telepon'),
                    subtitle: Text('0812-0000-2026'),
                  ),

                  const Divider(height: 1),

                  const ListTile(
                    leading: Icon(Icons.email_outlined),
                    title: Text('Email'),
                    subtitle: Text(
                      'dapurmamak@example.com',
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ======================================
            // C. DAFTAR MENU
            // ======================================

            Text(
              'Menu Favorit Kami',
              style: teks.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              'Pilihan makanan khas Medan untuk Anda.',
              style: teks.bodyMedium,
            ),

            const SizedBox(height: 14),

            // MENU 1
            const KartuMenu(
              nama: 'Nasi Gurih Medan',
              harga: 'Rp18.000',
              kategori: 'Makanan Utama',
              gambar:
                  'https://images.unsplash.com/photo-1546069901-ba9599a7e63c',
            ),

            const SizedBox(height: 14),

            // MENU 2
            const KartuMenu(
              nama: 'Soto Medan',
              harga: 'Rp22.000',
              kategori: 'Makanan Berkuah',
              gambar:
                  'https://images.unsplash.com/photo-1547592180-85f173990554',
            ),

            const SizedBox(height: 14),

            // MENU 3
            const KartuMenu(
              nama: 'Mie Gomak',
              harga: 'Rp15.000',
              kategori: 'Makanan Tradisional',
              gambar:
                  'https://images.unsplash.com/photo-1569718212165-3a8278d5f624',
            ),

            const SizedBox(height: 14),

            // MENU 4
            const KartuMenu(
              nama: 'Bika Ambon',
              harga: 'Rp25.000',
              kategori: 'Makanan Penutup',
              gambar:
                  'https://images.unsplash.com/photo-1608198093002-ad4e005484b5',
            ),

            const SizedBox(height: 24),

            // ======================================
            // D. TOMBOL MATERIAL DESIGN 3
            // ======================================

            Text(
              'Hubungi Kami',
              style: teks.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            // FilledButton
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  _tampilkanPesan(
                    context,
                    'Terima kasih telah memilih Dapur Mamak Medan!',
                  );
                },
                icon: const Icon(Icons.shopping_bag_outlined),
                label: const Text('Pesan Sekarang'),
              ),
            ),

            const SizedBox(height: 8),

            // OutlinedButton
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  _tampilkanPesan(
                    context,
                    'Lokasi usaha: Medan, Sumatera Utara',
                  );
                },
                icon: const Icon(Icons.map_outlined),
                label: const Text('Lihat Lokasi'),
              ),
            ),

            const SizedBox(height: 4),

            // TextButton
            Center(
              child: TextButton.icon(
                onPressed: () {
                  _tampilkanPesan(
                    context,
                    'Hubungi kami di 0812-0000-2026',
                  );
                },
                icon: const Icon(Icons.phone),
                label: const Text('Hubungi Penjual'),
              ),
            ),

            const SizedBox(height: 20),

            Center(
              child: Text(
                '© 2026 Dapur Mamak Medan',
                style: teks.bodySmall?.copyWith(
                  color: skema.onSurfaceVariant,
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
