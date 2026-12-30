import 'package:flutter/material.dart';

void main() {
  runApp(const BerkahCateringApp());
}

class AppColors {
  static const Color primary = Color(0xFF183D32);      // Hijau tua
  static const Color background = Color(0xFFF8F5ED);   // Krem latar
  static const Color beige = Color(0xFFECE3CD);        // Beige info/status
  static const Color primaryLight = Color(0xFFE3EBE7); // Hijau muda aktif
  static const Color surface = Colors.white;
  static const Color danger = Color(0xFFB3261E);       // Khusus Keluar
}

const TextStyle kEyebrow = TextStyle(
  fontSize: 11,
  letterSpacing: 1.2,
  fontWeight: FontWeight.w600,
  color: Colors.black54,
);

const TextStyle kHeading = TextStyle(
  fontFamily: 'serif',
  fontSize: 28,
  fontWeight: FontWeight.bold,
  color: AppColors.primary,
  height: 1.15,
);

String formatRupiah(int amount) {
  final str = amount.toString();
  final buffer = StringBuffer();
  for (int i = 0; i < str.length; i++) {
    final posFromEnd = str.length - i;
    buffer.write(str[i]);
    if (posFromEnd > 1 && posFromEnd % 3 == 1) buffer.write('.');
  }
  return 'Rp$buffer';
}

InputDecoration inputStyle(String? hint, {Widget? suffix}) {
  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(14),
    borderSide: BorderSide(color: Colors.grey.shade300),
  );
  return InputDecoration(
    hintText: hint,
    hintStyle: const TextStyle(color: Colors.black38, fontSize: 14),
    suffixIcon: suffix,
    filled: true,
    fillColor: Colors.white,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    border: border,
    enabledBorder: border,
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
    ),
  );
}

Widget labeledField(
  String label,
  TextEditingController? controller, {
  String? hint,
  bool obscure = false,
  TextInputType keyboardType = TextInputType.text,
  Widget? suffix,
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: obscure,
          keyboardType: keyboardType,
          decoration: inputStyle(hint, suffix: suffix),
        ),
      ],
    ),
  );
}

Widget infoBox(String title, String body) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: AppColors.beige,
      borderRadius: BorderRadius.circular(14),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 13,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          body,
          style: const TextStyle(fontSize: 12, color: Colors.black87),
        ),
      ],
    ),
  );
}

Widget foodImage({
  required String assetPath,
  required IconData fallbackIcon,
  double? width,
  double? height,
  double iconSize = 36,
  BorderRadius borderRadius = BorderRadius.zero,
}) {
  return ClipRRect(
    borderRadius: borderRadius,
    child: Image.asset(
      assetPath,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => Container(
        width: width,
        height: height,
        color: AppColors.primaryLight,
        child: Icon(fallbackIcon, size: iconSize, color: AppColors.primary),
      ),
    ),
  );
}

class BerkahCateringApp extends StatelessWidget {
  const BerkahCateringApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Berkah Catering',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          surface: AppColors.surface,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.background,
          elevation: 0,
          scrolledUnderElevation: 0,
          iconTheme: IconThemeData(color: AppColors.primary),
          titleTextStyle: TextStyle(
            color: AppColors.primary,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 52),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            textStyle: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

// ================= DATA =================

({String menu, String paket, int porsi, String tanggal, String alamat})?
    kLastOrder;

final List<Map<String, dynamic>> kMenus = [
  {
    'name': 'Nasi Kuning',
    'price': 50000,
    'priceText': 'Rp50.000',
    'category': 'Nasi Box',
    'shortDesc': 'Ayam rempah, telur balado & serundeng',
    'description':
        'Nasi kuning gurih dengan ayam rempah, telur balado, serundeng, sambal, dan lalapan segar.',
    'image': 'assets/images/nasi_kuning.jpeg',
    'icon': Icons.rice_bowl,
    'favorite': true,
  },
  {
    'name': 'Nasi Uduk',
    'price': 50000,
    'priceText': 'Rp50.000',
    'category': 'Nasi Box',
    'shortDesc': 'Ayam goreng, orek tempe & sambal',
    'description':
        'Nasi uduk gurih disajikan bersama ayam goreng, orek tempe, sambal, dan pelengkap segar.',
    'image': 'assets/images/nasi_uduk.jpeg',
    'icon': Icons.restaurant,
    'favorite': false,
  },
  {
    'name': 'Nasi Liwet',
    'price': 55000,
    'priceText': 'Rp55.000',
    'category': 'Nasi Box',
    'shortDesc': 'Ayam suwir, teri, lalapan & sambal',
    'description':
        'Nasi liwet khas dengan ayam suwir berbumbu, teri, lalapan segar, dan sambal.',
    'image': 'assets/images/nasi_liwet.jpeg',
    'icon': Icons.dinner_dining,
    'favorite': false,
  },
  {
    'name': 'Paket Prasmanan',
    'price': 65000,
    'priceText': 'Mulai Rp65.000',
    'category': 'Prasmanan',
    'shortDesc': 'Hidangan lengkap untuk berbagai acara',
    'description':
        'Pilihan sajian prasmanan lengkap untuk acara kantor, keluarga, dan syukuran.',
    'image': 'assets/images/prasmanan.jpeg',
    'icon': Icons.flatware,
    'favorite': false,
  },
];

// ================= 1. LOGIN =================

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Hero foto hidangan
              Stack(
                children: [
                  foodImage(
                    assetPath: 'assets/images/nasi_kuning.jpeg',
                    fallbackIcon: Icons.restaurant_menu,
                    width: double.infinity,
                    height: 200,
                    iconSize: 64,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          AppColors.primary.withValues(alpha: 0.2),
                          AppColors.primary.withValues(alpha: 0.88),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.restaurant_menu,
                                size: 16,
                                color: AppColors.primary,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'BERKAH CATERING',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.1,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        const Text(
                          'Hidangan Istimewa,\nMomen Lebih Bermakna.',
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: 'serif',
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            height: 1.25,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              const Text('AKUN PELANGGAN', style: kEyebrow),
              const SizedBox(height: 6),
              const Text('Selamat datang', style: kHeading),
              const SizedBox(height: 6),
              const Text(
                'Masuk untuk memesan hidangan favorit Anda.',
                style: TextStyle(fontSize: 13, color: Colors.black54),
              ),
              const SizedBox(height: 24),
              labeledField(
                'Email',
                null,
                hint: 'nama@contoh.id',
                keyboardType: TextInputType.emailAddress,
              ),
              labeledField(
                'Kata sandi',
                null,
                hint: 'Masukkan kata sandi',
                obscure: _obscure,
                suffix: IconButton(
                  icon: Icon(_obscure
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined),
                  onPressed: () => setState(() => _obscure = !_obscure),
                ),
              ),
              const SizedBox(height: 10),
              FilledButton(
                onPressed: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const MainNavigation()),
                ),
                child: const Text('Masuk'),
              ),
              const SizedBox(height: 14),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Belum punya akun? ',
                      style: TextStyle(color: Colors.black54),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const RegisterScreen()),
                      ),
                      child: const Text(
                        'Daftar',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= 2. DAFTAR =================

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buat akun')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text('PENDAFTARAN', style: kEyebrow),
          const SizedBox(height: 6),
          const Text('Daftar pelanggan', style: kHeading),
          const SizedBox(height: 6),
          const Text(
            'Lengkapi data untuk mulai memesan di Berkah Catering.',
            style: TextStyle(fontSize: 13, color: Colors.black54),
          ),
          const SizedBox(height: 24),
          labeledField(
            'Nama pelanggan / perusahaan',
            null,
            hint: 'Nama lengkap atau perusahaan',
          ),
          labeledField(
            'Email',
            null,
            hint: 'nama@contoh.id',
            keyboardType: TextInputType.emailAddress,
          ),
          labeledField(
            'Nomor telepon',
            null,
            hint: '08xx xxxx xxxx',
            keyboardType: TextInputType.phone,
          ),
          labeledField(
            'Kata sandi',
            null,
            hint: 'Minimal 8 karakter',
            obscure: _obscure,
            suffix: IconButton(
              icon: Icon(_obscure
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined),
              onPressed: () => setState(() => _obscure = !_obscure),
            ),
          ),
          const SizedBox(height: 10),
          FilledButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content: Text('Pendaftaran berhasil disimulasikan.')),
              );
              Navigator.pop(context);
            },
            child: const Text('Daftar'),
          ),
          const SizedBox(height: 12),
          Center(
            child: TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Sudah punya akun? Masuk',
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ================= NAVIGASI BAWAH =================

class MainNavigation extends StatefulWidget {
  final int initialIndex;

  const MainNavigation({super.key, this.initialIndex = 0});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  late int _index = widget.initialIndex;

  void _goTo(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(onOpenMenu: () => _goTo(1)),
      const MenuScreen(showBack: false),
      const StatusPesananScreen(showBack: false),
      const ProfilScreen(),
    ];

    return Scaffold(
      body: screens[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _goTo,
        backgroundColor: Colors.white,
        indicatorColor: AppColors.primaryLight,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: AppColors.primary),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.restaurant_menu),
            selectedIcon: Icon(Icons.restaurant_menu, color: AppColors.primary),
            label: 'Menu',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long, color: AppColors.primary),
            label: 'Pesanan',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: AppColors.primary),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

// ================= 3. BERANDA =================

class HomeScreen extends StatelessWidget {
  final VoidCallback onOpenMenu;

  const HomeScreen({super.key, required this.onOpenMenu});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('KATERING GOWA', style: kEyebrow),
                    SizedBox(height: 2),
                    Text('Halo, Alya!', style: kHeading),
                    SizedBox(height: 2),
                    Text(
                      'Mau sajikan apa untuk acara Anda?',
                      style: TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                  ],
                ),
              ),
              foodImage(
                assetPath: 'assets/images/profil_alya.jpeg',
                fallbackIcon: Icons.person,
                width: 46,
                height: 46,
                iconSize: 24,
                borderRadius: BorderRadius.circular(23),
              ),
            ],
          ),
          const SizedBox(height: 18),
          // Hero Banner
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Stack(
              children: [
                foodImage(
                  assetPath: 'assets/images/nasi_kuning.jpeg',
                  fallbackIcon: Icons.restaurant,
                  width: double.infinity,
                  height: 175,
                  iconSize: 60,
                ),
                Container(
                  height: 175,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        AppColors.primary.withValues(alpha: 0.94),
                        AppColors.primary.withValues(alpha: 0.30),
                      ],
                    ),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Jamuan istimewa,\ntanpa repot.',
                        style: TextStyle(
                          color: Colors.white,
                          fontFamily: 'serif',
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 14),
                      ElevatedButton(
                        onPressed: onOpenMenu,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.beige,
                          foregroundColor: AppColors.primary,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Lihat menu',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          // Kolom pencarian
          TextField(
            readOnly: true,
            onTap: onOpenMenu,
            decoration: inputStyle('Cari menu atau paket').copyWith(
              prefixIcon: const Icon(Icons.search, color: AppColors.primary),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Kategori',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _categoryButton('Nasi Box', Icons.rice_bowl, onOpenMenu),
              const SizedBox(width: 10),
              _categoryButton('Prasmanan', Icons.flatware, onOpenMenu),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Menu favorit',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: AppColors.primary,
                ),
              ),
              TextButton(
                onPressed: onOpenMenu,
                child: const Text(
                  'Lihat semua',
                  style: TextStyle(color: AppColors.primary),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          ...kMenus.take(2).map((menu) => MenuListCard(menu: menu)),
        ],
      ),
    );
  }

  Widget _categoryButton(String label, IconData icon, VoidCallback onTap) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: AppColors.primary, size: 20),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MenuListCard extends StatelessWidget {
  final Map<String, dynamic> menu;

  const MenuListCard({super.key, required this.menu});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetailMenuScreen(menu: menu)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              foodImage(
                assetPath: menu['image'] as String,
                fallbackIcon: menu['icon'] as IconData,
                width: 78,
                height: 78,
                iconSize: 30,
                borderRadius: BorderRadius.circular(12),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      menu['name'] as String,
                      style: const TextStyle(
                        fontFamily: 'serif',
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      menu['shortDesc'] as String,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${menu['priceText']} / porsi',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                size: 14,
                color: AppColors.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= 4. DAFTAR MENU =================

class MenuScreen extends StatefulWidget {
  final bool showBack;

  const MenuScreen({super.key, this.showBack = true});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  String selected = 'Semua';

  @override
  Widget build(BuildContext context) {
    final menus = selected == 'Semua'
        ? kMenus
        : kMenus.where((m) => m['category'] == selected).toList();

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: widget.showBack,
        title: const Text('Katalog'),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        children: [
          const Text('MENU KATERING', style: kEyebrow),
          const SizedBox(height: 4),
          const Text('Daftar menu', style: kHeading),
          const SizedBox(height: 4),
          Text(
            '${menus.length} menu tersedia',
            style: const TextStyle(color: Colors.black54, fontSize: 13),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            children: ['Semua', 'Nasi Box', 'Prasmanan'].map((c) {
              final active = selected == c;
              return ChoiceChip(
                label: Text(c),
                selected: active,
                selectedColor: AppColors.primary,
                backgroundColor: AppColors.primaryLight,
                side: BorderSide.none,
                showCheckmark: false,
                labelStyle: TextStyle(
                  color: active ? Colors.white : AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
                onSelected: (_) => setState(() => selected = c),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          ...menus.map((menu) => MenuListCard(menu: menu)),
        ],
      ),
    );
  }
}

// ================= 5. DETAIL MENU =================

class DetailMenuScreen extends StatefulWidget {
  final Map<String, dynamic> menu;

  const DetailMenuScreen({super.key, required this.menu});

  @override
  State<DetailMenuScreen> createState() => _DetailMenuScreenState();
}

class _DetailMenuScreenState extends State<DetailMenuScreen> {
  int quantity = 50;

  @override
  Widget build(BuildContext context) {
    final menu = widget.menu;
    final price = menu['price'] as int;
    final isPrasmanan = menu['category'] == 'Prasmanan';

    return Scaffold(
      appBar: AppBar(title: const Text('Detail menu')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          foodImage(
            assetPath: menu['image'] as String,
            fallbackIcon: menu['icon'] as IconData,
            width: double.infinity,
            height: 220,
            iconSize: 80,
            borderRadius: BorderRadius.circular(20),
          ),
          const SizedBox(height: 16),
          if (menu['favorite'] == true) ...[
            Align(
              alignment: Alignment.centerLeft,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.beige,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Favorit pelanggan',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
          Text(menu['name'] as String, style: kHeading),
          const SizedBox(height: 4),
          Text(
            '${menu['priceText']} / porsi',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            menu['description'] as String,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black54,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          infoBox(
            isPrasmanan
                ? 'Disajikan secara prasmanan'
                : 'Disajikan dalam nasi box',
            isPrasmanan
                ? 'Lengkap dengan peralatan sajian prasmanan.'
                : 'Dikemas rapi dan higienis untuk acara Anda.',
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Jumlah porsi',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                    Text(
                      'Untuk pesanan ini',
                      style: TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                  ],
                ),
              ),
              IconButton.outlined(
                onPressed: quantity > 10
                    ? () => setState(() => quantity -= 5)
                    : null,
                icon: const Icon(Icons.remove),
                color: AppColors.primary,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Text(
                  '$quantity',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton.outlined(
                onPressed: () => setState(() => quantity += 5),
                icon: const Icon(Icons.add),
                color: AppColors.primary,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Estimasi total: ${formatRupiah(price * quantity)}',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => PilihanPaketScreen(
                  menuName: menu['name'] as String,
                  menuPrice: price,
                  quantity: quantity,
                ),
              ),
            ),
            child: const Text('Tambah ke Pesanan'),
          ),
        ],
      ),
    );
  }
}

// ================= 6. PILIHAN PAKET =================

class PilihanPaketScreen extends StatefulWidget {
  final String menuName;
  final int menuPrice;
  final int quantity;

  const PilihanPaketScreen({
    super.key,
    required this.menuName,
    required this.menuPrice,
    required this.quantity,
  });

  @override
  State<PilihanPaketScreen> createState() => _PilihanPaketScreenState();
}

class _PilihanPaketScreenState extends State<PilihanPaketScreen> {
  String selected = 'Reguler';

  int priceOf(String paket) =>
      paket == 'Premium' ? widget.menuPrice + 15000 : widget.menuPrice;

  @override
  Widget build(BuildContext context) {
    final pakets = [
      (
        'Reguler',
        'Menu standar lengkap dengan lauk utama dan pelengkap.',
        Icons.inventory_2_outlined
      ),
      (
        'Premium',
        'Reguler ditambah lauk spesial dan hidangan penutup.',
        Icons.workspace_premium_outlined
      ),
      (
        'Custom',
        'Atur pilihan menu sesuai kebutuhan acara Anda.',
        Icons.tune
      ),
    ];

    final activeLabel = selected == 'Custom'
        ? 'Sesuai pilihan'
        : '${formatRupiah(priceOf(selected))}/porsi';

    return Scaffold(
      appBar: AppBar(title: const Text('Paket katering')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('PILIHAN PAKET', style: kEyebrow),
            const SizedBox(height: 4),
            const Text('Pilihan paket', style: kHeading),
            const SizedBox(height: 4),
            Text(
              'Pilih paket untuk ${widget.menuName} (${widget.quantity} porsi).',
              style: const TextStyle(fontSize: 13, color: Colors.black54),
            ),
            const SizedBox(height: 18),
            Expanded(
              child: ListView(
                children: pakets.map((p) {
                  final active = selected == p.$1;
                  final label = p.$1 == 'Custom'
                      ? 'Sesuai pilihan'
                      : '${formatRupiah(priceOf(p.$1))}/porsi';
                  return Card(
                    color: Colors.white,
                    elevation: 0,
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(
                        color:
                            active ? AppColors.primary : Colors.grey.shade200,
                        width: active ? 2 : 1,
                      ),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => setState(() => selected = p.$1),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: active
                                    ? AppColors.primary
                                    : AppColors.primaryLight,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                p.$3,
                                color:
                                    active ? Colors.white : AppColors.primary,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    p.$1,
                                    style: const TextStyle(
                                      fontFamily: 'serif',
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                  Text(
                                    label,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    p.$2,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              active
                                  ? Icons.check_circle
                                  : Icons.radio_button_unchecked,
                              color: AppColors.primary,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            infoBox(
              'Paket terpilih: $selected',
              'Harga per porsi: $activeLabel',
            ),
            const SizedBox(height: 14),
            FilledButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FormPemesananScreen(
                    menuName: widget.menuName,
                    paketName: selected,
                    pricePerPortion: priceOf(selected),
                    quantity: widget.quantity,
                  ),
                ),
              ),
              child: const Text('Lanjut ke Pemesanan'),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= 7. FORM PEMESANAN =================

class FormPemesananScreen extends StatefulWidget {
  final String menuName;
  final String paketName;
  final int pricePerPortion;
  final int quantity;

  const FormPemesananScreen({
    super.key,
    required this.menuName,
    required this.paketName,
    required this.pricePerPortion,
    required this.quantity,
  });

  @override
  State<FormPemesananScreen> createState() => _FormPemesananScreenState();
}

class _FormPemesananScreenState extends State<FormPemesananScreen> {
  final _nama = TextEditingController(text: 'Alya Putri');
  final _telp = TextEditingController(text: '0812 3456 7890');
  final _tgl = TextEditingController(text: '20 Januari 2027');
  final _alamat =
      TextEditingController(text: 'Jl. Poros Sungguminasa No. 21, Gowa');
  final _catatan = TextEditingController();

  @override
  void dispose() {
    for (final c in [_nama, _telp, _tgl, _alamat, _catatan]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Data pemesanan')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('DETAIL PENGIRIMAN', style: kEyebrow),
          const SizedBox(height: 4),
          const Text('Form pemesanan', style: kHeading),
          const SizedBox(height: 4),
          const Text(
            'Lengkapi informasi untuk pengantaran.',
            style: TextStyle(fontSize: 13, color: Colors.black54),
          ),
          const SizedBox(height: 20),
          labeledField('Nama pemesan', _nama),
          labeledField('Nomor telepon', _telp,
              keyboardType: TextInputType.phone),
          labeledField(
            'Tanggal pengantaran',
            _tgl,
            suffix: const Icon(Icons.calendar_today_outlined,
                color: AppColors.primary, size: 20),
          ),
          labeledField(
            'Alamat pengantaran',
            _alamat,
            suffix: const Icon(Icons.location_on_outlined,
                color: AppColors.primary, size: 20),
          ),
          labeledField(
            'Catatan (opsional)',
            _catatan,
            hint: 'Contoh: sambal dipisah',
          ),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: () {
              if (_nama.text.trim().isEmpty ||
                  _telp.text.trim().isEmpty ||
                  _tgl.text.trim().isEmpty ||
                  _alamat.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Lengkapi data pemesanan.')),
                );
                return;
              }
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => RingkasanPesananScreen(
                    menuName: widget.menuName,
                    paketName: widget.paketName,
                    pricePerPortion: widget.pricePerPortion,
                    quantity: widget.quantity,
                    tanggal: _tgl.text,
                    alamat: _alamat.text,
                  ),
                ),
              );
            },
            child: const Text('Lihat Ringkasan'),
          ),
        ],
      ),
    );
  }
}

// ================= 8. RINGKASAN PESANAN =================

class RingkasanPesananScreen extends StatelessWidget {
  final String menuName;
  final String paketName;
  final int pricePerPortion;
  final int quantity;
  final String tanggal;
  final String alamat;

  const RingkasanPesananScreen({
    super.key,
    required this.menuName,
    required this.paketName,
    required this.pricePerPortion,
    required this.quantity,
    required this.tanggal,
    required this.alamat,
  });

  @override
  Widget build(BuildContext context) {
    final total = formatRupiah(pricePerPortion * quantity);

    return Scaffold(
      appBar: AppBar(title: const Text('Periksa pesanan')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('SEBELUM KONFIRMASI', style: kEyebrow),
            const SizedBox(height: 4),
            const Text('Ringkasan pesanan', style: kHeading),
            const SizedBox(height: 4),
            const Text(
              'Periksa kembali detail pesanan dan pengantaran.',
              style: TextStyle(fontSize: 13, color: Colors.black54),
            ),
            const SizedBox(height: 18),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    menuName,
                    style: const TextStyle(
                      fontFamily: 'serif',
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text('Paket $paketName • $quantity porsi'),
                  const Divider(height: 24),
                  const Text(
                    'Tanggal pengantaran',
                    style: TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                  Text(
                    tanggal,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Alamat pengantaran',
                    style: TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                  Text(
                    alamat,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('$quantity x ${formatRupiah(pricePerPortion)}'),
                      Text(
                        total,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Total pesanan',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        total,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            infoBox(
              'Pesanan akan diantar',
              'Pastikan tanggal dan alamat pengantaran sudah benar sebelum konfirmasi.',
            ),
            const Spacer(),
            FilledButton(
              onPressed: () {
                kLastOrder = (
                  menu: menuName,
                  paket: paketName,
                  porsi: quantity,
                  tanggal: tanggal,
                  alamat: alamat,
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Pesanan #BK-0120 berhasil dikonfirmasi!'),
                  ),
                );
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MainNavigation(initialIndex: 2),
                  ),
                  (route) => false,
                );
              },
              child: const Text('Konfirmasi Pesanan'),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= 9. STATUS PESANAN =================

class StatusPesananScreen extends StatelessWidget {
  final bool showBack;

  const StatusPesananScreen({super.key, this.showBack = true});

  @override
  Widget build(BuildContext context) {
    final order = kLastOrder;
    const steps = [
      (
        'Pesanan Diterima',
        'Pesanan Anda sudah dikonfirmasi.',
        Icons.check,
        true
      ),
      (
        'Dalam Proses',
        'Dapur sedang menyiapkan hidangan.',
        Icons.schedule,
        true
      ),
      (
        'Dalam Pengiriman',
        'Pesanan belum berangkat.',
        Icons.local_shipping_outlined,
        false
      ),
      (
        'Selesai',
        'Menunggu pesanan diterima.',
        Icons.shopping_bag_outlined,
        false
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: showBack,
        title: const Text('Pelacakan'),
      ),
      body: order == null
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Belum ada pesanan.\nSilakan pilih menu untuk mulai memesan.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black54),
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const Text('PESANAN SAYA', style: kEyebrow),
                const SizedBox(height: 4),
                const Text('Status pesanan', style: kHeading),
                const SizedBox(height: 4),
                const Text(
                  'Pantau perjalanan hidangan Anda.',
                  style: TextStyle(fontSize: 13, color: Colors.black54),
                ),
                const SizedBox(height: 16),
                // Kartu hero nomor pesanan
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'PESANAN • #BK-0120',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 11,
                              letterSpacing: 1,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.beige,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text(
                              'Dalam Proses',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '${order.menu} • ${order.porsi} porsi',
                        style: const TextStyle(
                          fontFamily: 'serif',
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Pengantaran ${order.tanggal}',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                // Garis waktu 4 tahap
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Column(
                    children: List.generate(steps.length, (i) {
                      final step = steps[i];
                      final isActive = step.$4;
                      final isLast = i == steps.length - 1;
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            children: [
                              CircleAvatar(
                                radius: 16,
                                backgroundColor: isActive
                                    ? AppColors.primary
                                    : AppColors.primaryLight,
                                child: Icon(
                                  step.$3,
                                  size: 16,
                                  color: isActive
                                      ? Colors.white
                                      : AppColors.primary,
                                ),
                              ),
                              if (!isLast)
                                Container(
                                  width: 2,
                                  height: 36,
                                  color: isActive
                                      ? AppColors.primary
                                      : Colors.grey.shade300,
                                ),
                            ],
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Padding(
                              padding:
                                  const EdgeInsets.only(top: 2, bottom: 18),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    step.$1,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: isActive
                                          ? AppColors.primary
                                          : Colors.black45,
                                    ),
                                  ),
                                  Text(
                                    step.$2,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    }),
                  ),
                ),
                const SizedBox(height: 16),
                infoBox(
                  'Estimasi pengantaran',
                  '${order.tanggal} • Kabupaten Gowa',
                ),
              ],
            ),
    );
  }
}

// ================= 10. PROFIL PELANGGAN =================

class ProfilScreen extends StatelessWidget {
  const ProfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const items = [
      (Icons.receipt_long_outlined, 'Riwayat Pesanan'),
      (Icons.edit_outlined, 'Ubah Profil'),
      (Icons.settings_outlined, 'Pengaturan'),
      (Icons.help_outline, 'Bantuan'),
    ];

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Akun pelanggan'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('AKUN SAYA', style: kEyebrow),
          const SizedBox(height: 4),
          const Text('Profil pelanggan', style: kHeading),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                foodImage(
                  assetPath: 'assets/images/profil_alya.jpeg',
                  fallbackIcon: Icons.person,
                  width: 60,
                  height: 60,
                  iconSize: 30,
                  borderRadius: BorderRadius.circular(30),
                ),
                const SizedBox(width: 14),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Alya Putri',
                      style: TextStyle(
                        fontFamily: 'serif',
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'alya.putri@gmail.com',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    Text(
                      '0812 3456 7890',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              children: [
                ...items.map(
                  (item) => ListTile(
                    leading: Icon(item.$1, color: AppColors.primary),
                    title: Text(
                      item.$2,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    trailing: const Icon(Icons.chevron_right, size: 20),
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Menu ${item.$2} (pengembangan berikutnya).',
                        ),
                      ),
                    ),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.logout, color: AppColors.danger),
                  title: const Text(
                    'Keluar',
                    style: TextStyle(
                      color: AppColors.danger,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  trailing: const Icon(Icons.chevron_right, size: 20),
                  onTap: () => Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (route) => false,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Center(
            child: Column(
              children: [
                Text(
                  'CV. Berkah Nusantara Jaya',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
                Text(
                  'Kabupaten Gowa, Sulawesi Selatan',
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}