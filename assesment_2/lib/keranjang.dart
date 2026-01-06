import 'package:flutter/material.dart';
import 'data.dart';
import 'checkout.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  double get subtotal =>
      myCart.fold(0, (sum, item) => sum + (item.product.price * item.quantity));
  final double shippingCost = 20000;
  final double voucherDiscount = 0;

  // Dialog: Konfirmasi Hapus
  void _confirmDelete(int index) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Hapus Produk?"),
        content: const Text("Yakin ingin menghapus produk ini dari keranjang?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Batal")),
          TextButton(
            onPressed: () {
              setState(() => myCart.removeAt(index));
              Navigator.pop(ctx);
            },
            child: const Text("Hapus", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Keranjang Saya")),
      body: myCart.isEmpty
          ? const Center(child: Text("Keranjang Anda Kosong"))
          : Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: myCart.length,
                    separatorBuilder: (ctx, i) => const Divider(),
                    itemBuilder: (context, index) {
                      final item = myCart[index];
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.blue),
                            onPressed: () => _confirmDelete(index),
                          ),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: Image.network(item.product.image, width: 60, height: 60, fit: BoxFit.cover),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.product.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)),
                                Text("Size: ${item.size} | Color: ${item.color}", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                                Text(formatRupiah(item.product.price), style: const TextStyle(fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              InkWell(
                                onTap: () { if (item.quantity > 1) setState(() => item.quantity--); },
                                child: Container(padding: const EdgeInsets.all(4), color: const Color.fromARGB(255, 165, 0, 0), child: const Icon(Icons.remove, color: Colors.white, size: 16)),
                              ),
                              Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: Text("${item.quantity}")),
                              InkWell(
                                onTap: () => setState(() => item.quantity++),
                                child: Container(padding: const EdgeInsets.all(4), color: const Color.fromARGB(255, 165, 0, 0), child: const Icon(Icons.add, color: Colors.white, size: 16)),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.3), blurRadius: 5, offset: const Offset(0, -3))]),
                  child: Column(
                    children: [
                      _rowSummary("Subtotal Produk", subtotal),
                      _rowSummary("Pengiriman", shippingCost),
                      const Divider(),
                      _rowSummary("Total Pembayaran", subtotal + shippingCost - voucherDiscount, isBold: true),
                      const SizedBox(height: 15),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 165, 0, 0), foregroundColor: Colors.white),
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => CheckoutScreen(total: subtotal + shippingCost)));
                          },
                          child: const Text("Checkout", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _rowSummary(String label, double val, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
          Text(formatRupiah(val), style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }
}