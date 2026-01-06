import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'data.dart';
import 'models.dart';

class CheckoutScreen extends StatefulWidget {
  final double total;
  const CheckoutScreen({super.key, required this.total});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  Map<String, dynamic>? userAddress;
  bool isLoadingAddress = true;
  bool isPaying = false;

  @override
  void initState() {
    super.initState();
    _fetchUserAddress();
  }

  // HTTP Request 2 GET alamat user
  Future<void> _fetchUserAddress() async {
    try {
      final response = await http.get(
        Uri.parse('https://fakestoreapi.com/users/1'),
      );
      if (response.statusCode == 200) {
        if (mounted) {
          setState(() {
            userAddress = json.decode(response.body);
            isLoadingAddress = false;
          });
        }
      }
    } catch (e) {
      print(e);
    }
  }

  // HTTP Request 3 POST order
  Future<void> _processPayment() async {
    setState(() => isPaying = true);

    try {
      final url = Uri.parse('https://fakestoreapi.com/carts');
      final response = await http.post(
        url,
        body: jsonEncode({
          'userId': 1,
          'date': DateTime.now().toString(),
          'products': [
            {'productId': 3, 'quantity': 1},
          ],
        }),
      );

      if (!mounted) return;

      setState(() => isPaying = false);

      if (response.statusCode == 200 || response.statusCode == 201) {
        myHistory.add({
          'orderId': "LOKAL-${DateTime.now().millisecondsSinceEpoch}",
          'date': DateTime.now().toString(),
          'total': widget.total,
          'items': List<CartItem>.from(myCart),
          'isLocal': true,
        });

        setState(() => myCart.clear());

        _showSuccessBottomSheet();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Gagal: Kode ${response.statusCode}"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => isPaying = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error Koneksi: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _showSuccessBottomSheet() {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          height: 300,
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, color: Colors.green, size: 80),
              const SizedBox(height: 20),
              const Text(
                "Pembayaran Berhasil!",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(""),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () =>
                      Navigator.of(context).popUntil((route) => route.isFirst),
                  child: const Text("Kembali ke Home"),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Checkout")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Alamat Pengiriman",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Card(
              margin: const EdgeInsets.symmetric(vertical: 10),
              child: ListTile(
                leading: const Icon(
                  Icons.location_on,
                  color: Color.fromARGB(255, 0, 0, 0),
                ),
                title: isLoadingAddress
                    ? const Text("Loading nama...")
                    : Text(
                        "${userAddress?['name']['firstname']} ${userAddress?['name']['lastname']}",
                      ),
                subtitle: isLoadingAddress
                    ? const Text("Loading alamat...")
                    : Text(
                        "Jalan ${userAddress?['address']['street']}, Kota ${userAddress?['address']['city']}",
                      ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Ringkasan Pesanan",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: myCart.length,
                itemBuilder: (ctx, i) {
                  final item = myCart[i];
                  return ListTile(
                    title: Text(item.product.title),
                    subtitle: Text(
                      "${item.quantity} x ${formatRupiah(item.product.price)}",
                    ),
                    trailing: Text(
                      formatRupiah(item.product.price * item.quantity),
                    ),
                  );
                },
              ),
            ),
            const Divider(thickness: 2),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Total Tagihan:",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  formatRupiah(widget.total),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 165, 0, 0),
                  foregroundColor: Colors.white,
                ),
                onPressed: isPaying ? null : _processPayment,
                child: isPaying
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Bayar Sekarang"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
