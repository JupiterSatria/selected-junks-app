import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'data.dart'; 
import 'models.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<dynamic> combinedHistory = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    combinedHistory.clear();

    combinedHistory.addAll(myHistory.reversed);

    try {
      final response = await http.get(Uri.parse('https://fakestoreapi.com/carts/user/1'));
      if (response.statusCode == 200) {
        List apiData = json.decode(response.body);

        for (var item in apiData) {
          item['isLocal'] = false;
        }
        combinedHistory.addAll(apiData);
      }
    } catch (e) {
      print("Gagal load API history: $e");
    }

    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }

  void _confirmClearHistory() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Hapus Riwayat"),
        content: const Text("Hapus semua catatan transaksi ini dari aplikasi?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Batal")),
          TextButton(
            onPressed: () {
              myHistory.clear();
              
              setState(() {
                combinedHistory.clear();
              });

              Navigator.pop(ctx); 
              
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Riwayat berhasil dihapus")),
              );
            },
            child: const Text("Hapus", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showDetail(dynamic order) {
    bool isLocal = order['isLocal'] ?? false;
    List items = isLocal ? order['items'] : order['products'];

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          width: double.infinity,
          child: Column(
            mainAxisSize: MainAxisSize.min, 
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Detail Barang", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const Divider(),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true, 
                  itemCount: items.length,
                  itemBuilder: (ctx, i) {
                    if (isLocal) {
                      CartItem item = items[i];
                      return ListTile(
                        leading: Image.network(item.product.image, width: 40),
                        title: Text(item.product.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                        subtitle: Text("${item.quantity} x ${formatRupiah(item.product.price)}"),
                        trailing: Text(item.size),
                      );
                    } else {
                      var item = items[i];
                      return ListTile(
                        leading: const Icon(Icons.image_not_supported),
                        title: Text("Product ID: ${item['productId']}"),
                        subtitle: Text("Qty: ${item['quantity']}"),
                      );
                    }
                  },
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
      appBar: AppBar(
        title: const Text("Riwayat Pesanan"),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: _confirmClearHistory,
          )
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : combinedHistory.isEmpty
              ? const Center(child: Text("Belum ada riwayat"))
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: combinedHistory.length,
                  separatorBuilder: (ctx, i) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final order = combinedHistory[index];
                    bool isLocal = order['isLocal'] ?? false;

                    return Card(
                      color: isLocal ? Colors.white : Colors.grey[100],
                      elevation: 2,
                      child: ListTile(
                        leading: Icon(
                          Icons.shopping_bag, 
                          color: isLocal ? Colors.green : Colors.grey
                        ),
                        title: Text(
                          isLocal ? "Order #${order['orderId']}" : "Order API #${order['id']}",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Tanggal: ${order['date'].toString().substring(0, 10)}"),
                            if (isLocal) 
                              Text("Total: ${formatRupiah(order['total'])}", style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold))
                            else
                              const Text("Data Dummy Server", style: TextStyle(fontSize: 10, fontStyle: FontStyle.italic)),
                          ],
                        ),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                        onTap: () => _showDetail(order),
                      ),
                    );
                  },
                ),
    );
  }
}