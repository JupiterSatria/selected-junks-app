import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'models.dart';
import 'data.dart';
import 'keranjang.dart';
import 'history.dart';
import 'wishlist.dart';

class ProductDetailScreen extends StatefulWidget {
  final int productId;
  const ProductDetailScreen({super.key, this.productId = 3});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  String? selectedSize;
  String? selectedColor;
  bool isLoading = true;

  bool isFavorite = false;

  final List<String> sizes = ['S', 'M', 'L', 'XL'];
  final List<String> colors = ['Navy', 'Brown'];

  @override
  void initState() {
    super.initState();
    _fetchProductData();
  }

  //HTTP request 1 GET data product
  Future<void> _fetchProductData() async {
    try {
      final response = await http.get(
        Uri.parse('https://fakestoreapi.com/products/${widget.productId}'),
      );

      if (response.statusCode == 200) {
        if (mounted) {
          setState(() {
            globalProductData = Product.fromJson(json.decode(response.body));
            isLoading = false;

            isFavorite = myWishlist.any(
              (item) => item.id == globalProductData!.id,
            );
          });
        }
      }
    } catch (e) {
      print("Error loading product: $e");
    }
  }

  void _toggleWishlist() {
    setState(() {
      if (isFavorite) {
        myWishlist.removeWhere((item) => item.id == globalProductData!.id);
        isFavorite = false;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Dihapus dari Wishlist")));
      } else {
        myWishlist.add(globalProductData!);
        isFavorite = true;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Ditambahkan ke Wishlist "),
            backgroundColor: Colors.green,
          ),
        );
      }
    });
  }

  void _addToCart() {
    if (selectedSize == null || selectedColor == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Harap pilih Size dan Warna dulu!")),
      );
      return;
    }

    setState(() {
      myCart.add(
        CartItem(
          product: globalProductData!,
          size: selectedSize!,
          color: selectedColor!,
        ),
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Berhasil masuk keranjang!"),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CartScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Selected Junks"),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const WishlistScreen()),
              ).then((_) {
                setState(() {
                  isFavorite = myWishlist.any(
                    (item) => item.id == globalProductData!.id,
                  );
                });
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const HistoryScreen()),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton(
              icon: const Icon(Icons.shopping_bag_outlined),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CartScreen()),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Home / Kategori / Produk",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),

            Stack(
              children: [
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      globalProductData!.image,
                      height: 250,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 25,
                    child: IconButton(
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite ? Colors.pink : Colors.grey,
                        size: 30,
                      ),
                      onPressed: _toggleWishlist,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Text(
              globalProductData!.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text("Start from", style: TextStyle(color: Colors.grey[600])),
            Text(
              formatRupiah(globalProductData!.price),
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            Text(
              globalProductData!.description,
              style: const TextStyle(height: 1.5),
            ),
            const SizedBox(height: 20),

            const Text(
              "Choose Size",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            DropdownButtonFormField<String>(
              value: selectedSize,
              decoration: const InputDecoration(border: OutlineInputBorder()),
              hint: const Text("Select Size"),
              items: sizes
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (val) => setState(() => selectedSize = val),
            ),

            const SizedBox(height: 15),

            const Text(
              "Choose Color",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            DropdownButtonFormField<String>(
              value: selectedColor,
              decoration: const InputDecoration(border: OutlineInputBorder()),
              hint: const Text("Select Color"),
              items: colors
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (val) => setState(() => selectedColor = val),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 165, 0, 0),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                onPressed: _addToCart,
                icon: const Icon(Icons.shopping_cart),
                label: const Text(
                  "Masukkan Keranjang",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
