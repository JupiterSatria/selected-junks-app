import 'package:flutter/material.dart';

void main() => runApp(const SelectedJunksApp());

class SelectedJunksApp extends StatelessWidget {
  const SelectedJunksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Selected Junks',
      debugShowCheckedModeBanner: false,
      // Mengatur tema default agar AppBar konsisten
      theme: ThemeData(
        primaryColor: Colors.black,
        scaffoldBackgroundColor: Colors.black, // Default background hitam
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white, // Teks & Ikon putih
          elevation: 0,
        ),
        // Mengatur gaya tombol default
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
          ),
        ),
      ),
      home: const LoginPage(),
    );
  }
}

// --- DATA DUMMY (GAMBAR SUDAH DIGANTI SEPATU ASLI) ---
List<Map<String, dynamic>> produkList = [
  {
    'nama': 'Nike Dunk Low Retro White Black (Panda)',
    'harga': '1.850.000',
    'size': '42',
    'kondisi': 'Mulus 95% (Box Ori)',
    'deskripsi':
        'Sneakers paling dicari. Warna panda classic, kondisi sangat terawat. Pemakaian wajar 2 bulan.',
    // Link gambar Nike Dunk Panda asli
    'image':
        'https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
    'status': 'Disetujui',
    'created_at': '2025-01-01',
  },
  {
    'nama': 'New Balance 550 White Green OG',
    'harga': '2.100.000',
    'size': '43',
    'kondisi': 'Like New 99%',
    'deskripsi':
        'Vibes retro basket 80an. Warna putih hijau OG. Baru dipake fitting doang, salah size.',
    // Link gambar New Balance 550 asli
    'image':
        'https://images.unsplash.com/photo-1603808506850-29c505336034?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
    'status': 'Disetujui',
    'created_at': '2025-01-02',
  },
  // Tambahan data dummy biar kelihatan rame
  {
    'nama': 'Converse Chuck 70 High Top Black',
    'harga': '750.000',
    'size': '41',
    'kondisi': 'Good 85%',
    'deskripsi':
        'Sepatu tempur harian. Canvas tebal, insole empuk. Minus pemakaian wajar di midsole.',
    'image':
        'https://images.unsplash.com/photo-1491553895911-0055eca6402d?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
    'status': 'Disetujui',
    'created_at': '2025-01-03',
  },
  {
    'nama': 'Air Jordan 1 High OG "Chicago"',
    'harga': '8.500.000',
    'size': '44',
    'kondisi': 'Collector Item (VNDS)',
    'deskripsi':
        'Holy grail. Very Near Deadstock. Lengkap semua sampai struk pembelian. Hanya untuk kolektor serius.',
    'image':
        'https://images.unsplash.com/photo-1556906781-9a412961c28c?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
    'status': 'Disetujui',
    'created_at': '2025-01-03',
  },
];

// --- HALAMAN LOGIN ---
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController userC = TextEditingController();
  final TextEditingController passC = TextEditingController();
  bool isLoading = false;

  void _login() async {
    final u = userC.text.trim();
    final p = passC.text.trim();

    if (u.isEmpty || p.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Isi username & password terlebih dahulu'),
        ),
      );
      return;
    }

    setState(() => isLoading = true);
    await Future.delayed(const Duration(milliseconds: 700));
    setState(() => isLoading = false);

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const MarketplacePage()),
    );

    if (u == 'admin' && p == 'admin') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Login sebagai admin (demo).'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Background Hitam
      body: Stack(
        children: [
          Center(
            child: Container(
              width: 340,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white, // Kartu Login Putih
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Selected Junks',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: userC,
                    decoration: const InputDecoration(
                      labelText: 'Username',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: passC,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Password',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(45),
                      backgroundColor: Colors.black, // Tombol Hitam
                      foregroundColor: Colors.white, // Teks Putih
                    ),
                    onPressed: _login,
                    child: const Text('Login'),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () {
                      userC.text = 'admin';
                      passC.text = 'admin';
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Akun: admin / admin')),
                      );
                    },
                    child: const Text('Isi contoh akun'),
                  ),
                ],
              ),
            ),
          ),
          if (isLoading)
            Container(
              color: Colors.black.withOpacity(0.5),
              child: const Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            ),
        ],
      ),
    );
  }
}

// --- HALAMAN MARKETPLACE (YANG DIUBAH) ---
class MarketplacePage extends StatefulWidget {
  const MarketplacePage({super.key});

  @override
  State<MarketplacePage> createState() => _MarketplacePageState();
}

class _MarketplacePageState extends State<MarketplacePage> {
  Future<void> _openJual() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const JualProdukPage()),
    );
    setState(() {});
  }

  Future<void> _openAdmin() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AdminPage()),
    );
    setState(() {});
  }

  void _showOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Options',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ListTile(
                leading: const Icon(Icons.info),
                title: const Text('Tentang Selected Junks'),
                onTap: () => Navigator.pop(ctx),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final approved = produkList
        .where((p) => p['status'] == 'Disetujui')
        .toList()
        .reversed
        .toList();

    return Scaffold(
      backgroundColor: Colors.black, // Background Layar Hitam
      appBar: AppBar(
        backgroundColor: Colors.black, // Header Hitam
        elevation: 0,
        title: const Text(
          'Selected Junks',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: _openJual,
            icon: const Icon(Icons.add_circle_outline, color: Colors.white),
            tooltip: 'Jual Produk',
          ),
          IconButton(
            onPressed: _openAdmin,
            icon: const Icon(
              Icons.admin_panel_settings_outlined,
              color: Colors.white,
            ),
            tooltip: 'Admin Panel',
          ),
          IconButton(
            onPressed: _showOptions,
            icon: const Icon(Icons.more_vert, color: Colors.white),
            tooltip: 'Options',
          ),
        ],
      ),
      body: Padding(
        // Padding diubah sedikit agar lebih lega
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: approved.isEmpty
            ? Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.shopping_bag_outlined,
                      size: 60,
                      color: Colors.white54,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Belum ada produk tersedia',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: _openJual,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                      ),
                      icon: const Icon(Icons.add),
                      label: const Text('Mulai Jual Produk'),
                    ),
                  ],
                ),
              )
            : GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount:
                      4, // PERUBAHAN UTAMA: Menjadi 4 kolom (tampilan web)
                  crossAxisSpacing: 16, // Jarak antar kolom lebih lega
                  mainAxisSpacing: 16, // Jarak antar baris lebih lega
                  childAspectRatio:
                      0.8, // Rasio kartu disesuaikan agar tidak terlalu tinggi
                ),
                itemCount: approved.length,
                itemBuilder: (context, i) {
                  final p = approved[i];
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white, // Kartu Produk Putih
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.white.withOpacity(0.1),
                          blurRadius: 5,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    // Menggunakan ClipRRect agar gambar tidak keluar dari border radius
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Bagian Gambar (Menggunakan AspectRatio agar persegi)
                          AspectRatio(
                            aspectRatio:
                                1.0, // Membuat area gambar menjadi persegi (1:1)
                            child: Container(
                              color: Colors.grey[200], // Placeholder color
                              width: double.infinity,
                              child: Image.network(
                                p['image'] ?? '',
                                fit: BoxFit
                                    .cover, // Gambar memenuhi area persegi
                                errorBuilder: (_, __, ___) => Container(
                                  color: Colors.grey[300],
                                  child: const Icon(
                                    Icons.image_not_supported,
                                    size: 40,
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          // Bagian Informasi
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        p['nama'] ?? '-',
                                        maxLines: 2, // Bisa 2 baris
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14,
                                          height: 1.2,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.grey[100],
                                          borderRadius: BorderRadius.circular(
                                            4,
                                          ),
                                        ),
                                        child: Text(
                                          'Size ${p['size'] ?? '-'}',
                                          style: TextStyle(
                                            color: Colors.grey[800],
                                            fontSize: 11,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    'Rp ${p['harga'] ?? '-'}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                      color: Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}

// --- HALAMAN JUAL PRODUK ---
class JualProdukPage extends StatefulWidget {
  const JualProdukPage({super.key});

  @override
  State<JualProdukPage> createState() => _JualProdukPageState();
}

class _JualProdukPageState extends State<JualProdukPage> {
  final namaC = TextEditingController();
  final hargaC = TextEditingController();
  final sizeC = TextEditingController();
  final kondisiC = TextEditingController();
  final desC = TextEditingController();
  bool isLoading = false;

  Future<void> _submit() async {
    final nama = namaC.text.trim();
    final harga = hargaC.text.trim();
    if (nama.isEmpty || harga.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Nama & harga harus diisi')));
      return;
    }

    setState(() => isLoading = true);
    await Future.delayed(const Duration(milliseconds: 700));

    // Gunakan gambar placeholder sepatu jika user menambah produk baru
    // (Karena kita belum ada fitur upload gambar)
    const placeholderShoeImage =
        'https://images.unsplash.com/photo-1512374382149-233c42b6a83b?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80';

    produkList.add({
      'nama': nama,
      'harga': harga,
      'size': sizeC.text.trim(),
      'kondisi': kondisiC.text.trim(),
      'deskripsi': desC.text.trim(),
      'image': placeholderShoeImage, // Tambahkan image default
      'status': 'Pending',
      'created_at': DateTime.now().toIso8601String(),
    });

    setState(() => isLoading = false);

    if (!mounted) return;
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Produk dikirim, menunggu ACC admin')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Background Hitam
      appBar: AppBar(
        title: const Text('Jual Produk'),
        backgroundColor: Colors.black, // Header Hitam
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              // Batasi lebar form agar tidak terlalu lebar di layar besar
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600),
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors
                        .white, // Form dalam container Putih agar input jelas
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Detail Produk',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      _buildField(
                        'Nama Produk (Misal: Nike Air Force 1)',
                        namaC,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _buildField(
                              'Harga (Rp)',
                              hargaC,
                              keyboard: TextInputType.number,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildField('Size (Misal: 42)', sizeC),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _buildField(
                        'Kondisi (Misal: Baru / Bekas 90%)',
                        kondisiC,
                      ),
                      const SizedBox(height: 16),
                      _buildField('Deskripsi Lengkap', desC, maxLines: 4),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: _submit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black, // Tombol Hitam
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          'Kirim Produk untu di-review',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (isLoading)
            Container(
              color: Colors.black.withOpacity(0.5),
              child: const Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildField(
    String label,
    TextEditingController c, {
    int maxLines = 1,
    TextInputType keyboard = TextInputType.text,
  }) {
    return TextField(
      controller: c,
      maxLines: maxLines,
      keyboardType: keyboard,
      decoration: InputDecoration(
        labelText: label,
        alignLabelWithHint: maxLines > 1,
        border: const OutlineInputBorder(),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.black, width: 2),
        ),
        filled: true,
        fillColor: Colors.grey.shade50,
      ),
    );
  }
}

// --- HALAMAN ADMIN ---
class AdminPage extends StatefulWidget {
  const AdminPage({super.key});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  bool isProcessing = false;

  Future<void> _confirmAndApprove(int globalIndex) async {
    final prod = produkList[globalIndex];

    final res = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi ACC'),
        content: Text('Yakin ingin ACC produk "${prod['nama']}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: TextButton.styleFrom(foregroundColor: Colors.green),
            child: const Text('YA, SETUJUI'),
          ),
        ],
      ),
    );

    if (res != true) return;

    setState(() => isProcessing = true);
    await Future.delayed(const Duration(milliseconds: 600));

    produkList[globalIndex]['status'] = 'Disetujui';

    setState(() => isProcessing = false);

    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Produk telah di-ACC')));
  }

  void _deleteProduct(int globalIndex) {
    final name = produkList[globalIndex]['nama'] ?? '-';
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Produk'),
        content: Text('Hapus produk "$name"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              setState(() => produkList.removeAt(globalIndex));
              Navigator.pop(ctx);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Produk $name dihapus')));
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('HAPUS'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pending = produkList
        .asMap()
        .entries
        .where((e) => e.value['status'] == 'Pending')
        .toList();

    return Scaffold(
      backgroundColor: Colors.black, // Background Hitam
      appBar: AppBar(
        title: const Text('Admin Panel (Pending)'),
        backgroundColor: Colors.black, // Header Hitam
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          pending.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(
                        Icons.check_circle_outline,
                        size: 60,
                        color: Colors.white54,
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Semua beres! Tidak ada produk pending.',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: pending.length,
                  itemBuilder: (context, i) {
                    final entry = pending[i];
                    final globalIndex = entry.key;
                    final p = entry.value;
                    return Card(
                      color: Colors.white, // Kartu Putih
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Thumbnail gambar di admin
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                p['image'] ?? '',
                                width: 80,
                                height: 80,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  color: Colors.grey[300],
                                  width: 80,
                                  height: 80,
                                  child: const Icon(Icons.image),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    p['nama'] ?? '-',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Size: ${p['size']} | Kondisi: ${p['kondisi']}',
                                  ),
                                  Text(
                                    'Rp ${p['harga']}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      TextButton.icon(
                                        onPressed: () =>
                                            _deleteProduct(globalIndex),
                                        icon: const Icon(
                                          Icons.delete_outline,
                                          size: 20,
                                        ),
                                        label: const Text('Tolak'),
                                        style: TextButton.styleFrom(
                                          foregroundColor: Colors.red,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      ElevatedButton.icon(
                                        onPressed: () =>
                                            _confirmAndApprove(globalIndex),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.green,
                                          foregroundColor: Colors.white,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 16,
                                            vertical: 8,
                                          ),
                                        ),
                                        icon: const Icon(Icons.check, size: 20),
                                        label: const Text('Setujui'),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
          if (isProcessing)
            Container(
              color: Colors.black.withOpacity(0.5),
              child: const Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            ),
        ],
      ),
    );
  }
}
