import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF00695C),
        secondary: const Color(0xFFF57C00),
      ),
      useMaterial3: true,
      scaffoldBackgroundColor: const Color(0xFFF3F7F5),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF004D40),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        elevation: 4,
        margin: const EdgeInsets.symmetric(vertical: 10),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
        ),
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Belleza Natural',
      theme: theme,
      initialRoute: HomePage.routeName,
      routes: {
        HomePage.routeName: (context) => const HomePage(),
        NaturePage.routeName: (context) => const NaturePage(),
        ProfilePage.routeName: (context) => const ProfilePage(),
      },
    );
  }
}

class HomePage extends StatefulWidget {
  static const routeName = '/';
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

// 👇 Solo State<HomePage>, sin RouteAware
class _HomePageState extends State<HomePage> {
  final List<String> assetImages = [
    'assets/image1.jpeg',
    'assets/image2.jpeg',
    'assets/image3.jpeg',
  ];
  String featuredImage = '';

  @override
  void initState() {
    super.initState();
    _setFeaturedImage();
  }

  // didChangeDependencies, dispose y didPopNext eliminados ✅

  void _setFeaturedImage() {
    String nextImage;
    do {
      nextImage = assetImages[Random().nextInt(assetImages.length)];
    } while (nextImage == featuredImage && assetImages.length > 1);

    setState(() {
      featuredImage = nextImage;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.menu_rounded),
          onPressed: () {},
          tooltip: 'Menú',
        ),
        title: const Text('Belleza Natural'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: Image.asset(
                  featuredImage,
                  fit: BoxFit.cover,
                  height: 220,
                  width: double.infinity,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          Image.network(
                            'https://t4.ftcdn.net/jpg/02/56/10/07/360_F_256100731_qNLp6MQ3FjYtA3Freu9epjhsAj2cwU9c.jpg',
                            height: 140,
                            fit: BoxFit.cover,
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Montaña majestuosa',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        children: [
                          Image.network(
                            'https://static.vecteezy.com/system/resources/thumbnails/008/062/987/small/travel-to-the-beautiful-colorful-majestic-waterfall-in-national-park-forest-during-autumn-soft-water-of-the-stream-in-the-natural-park-photo.jpg',
                            height: 140,
                            fit: BoxFit.cover,
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Río sereno',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Explora la naturaleza y su magia',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 18),
                    ),
                    child: const Icon(Icons.ondemand_video_outlined, size: 28),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 1,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 18),
                    ),
                    child: const Icon(Icons.mic_none, size: 28),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFD32F2F),
                      padding: const EdgeInsets.symmetric(vertical: 18),
                    ),
                    onPressed: () {},
                    child: const Icon(
                      Icons.call,
                      size: 28,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(
          context,
          NaturePage.routeName,
        ).then((_) => _setFeaturedImage()),
        tooltip: 'Ir a Más naturaleza',
        child: const Icon(Icons.arrow_forward),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
        ),
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _FooterButton(
              icon: Icons.home,
              label: 'Inicio',
              tooltip: 'Inicio',
              onTap: () {},
            ),
            _FooterButton(
              icon: Icons.chat_bubble_outline,
              label: 'History',
              tooltip: 'Historial de chat',
              onTap: () {},
            ),
            _FooterButton(
              icon: Icons.person,
              label: 'Perfil',
              tooltip: 'Perfil de explorador',
              onTap: () => Navigator.pushNamed(
                context,
                ProfilePage.routeName,
              ).then((_) => _setFeaturedImage()),
            ),
          ],
        ),
      ),
    );
  }
}

class NaturePage extends StatefulWidget {
  static const routeName = '/nature';
  const NaturePage({super.key});

  @override
  State<NaturePage> createState() => _NaturePageState();
}

class _NaturePageState extends State<NaturePage> {
  final List<String> forestImages = [
    'assets/image4.jpeg',
    'assets/image5.jpeg',
    'assets/image6.jpeg',
  ];
  late final String forestImage;

  @override
  void initState() {
    super.initState();
    forestImage = forestImages[Random().nextInt(forestImages.length)];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Más naturaleza'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
          tooltip: 'Volver',
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.asset(
                  forestImage,
                  width: double.infinity,
                  height: 320,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'La serenidad del bosque',
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pop(context),
        tooltip: 'Volver',
        child: const Icon(Icons.arrow_back),
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  static const routeName = '/profile';
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil de explorador'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
          tooltip: 'Volver',
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 28),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 62,
              backgroundColor: Color(0xFFB2DFDB),
              child: Icon(Icons.person, size: 64, color: Color(0xFF004D40)),
            ),
            const SizedBox(height: 18),
            const Text(
              'Explorador de la naturaleza',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Nivel aventurero 🌍',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 24),
            const Text(
              'Galería de recuerdos',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 16),
            const Text(
              'Logros de exploración',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 12,
                ),
                child: Column(
                  children: const [
                    _AchievementTile(text: 'Visitaste la montaña'),
                    _AchievementTile(text: 'Exploraste el río'),
                    _AchievementTile(text: 'Descubriste el bosque'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FooterButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final String tooltip;
  final VoidCallback onTap;

  const _FooterButton({
    required this.icon,
    required this.label,
    required this.tooltip,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: Icon(icon, color: const Color(0xFF004D40)),
          onPressed: onTap,
          tooltip: tooltip,
        ),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class _AchievementTile extends StatelessWidget {
  final String text;
  const _AchievementTile({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Color(0xFF00796B)),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }
}
