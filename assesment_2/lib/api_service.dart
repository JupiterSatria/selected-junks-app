import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models.dart';

class ApiService {
  final String baseUrl = "https://fakestoreapi.com";

  // HTTP REQUEST 1 GET Ambil semua produk
  Future<List<Product>> fetchProducts() async {
    final response = await http.get(Uri.parse('$baseUrl/products'));

    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((data) => Product.fromJson(data)).toList();
    } else {
      throw Exception('Gagal load produk');
    }
  }

  // HTTP REQUEST 2 GET Simulasi ambil data User untuk alamat
  Future<Map<String, dynamic>> fetchUserAddress() async {
    final response = await http.get(Uri.parse('$baseUrl/users/1'));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Gagal load user');
    }
  }

  // HTTP REQUEST 3 POST Simulasi Checkout
  Future<bool> postOrder(Map<String, dynamic> orderData) async {
    final response = await http.post(
      Uri.parse('$baseUrl/carts'),
      body: jsonEncode({
        'userId': 1,
        'date': DateTime.now().toString(),
        'products': orderData['items']
      }),
    );
    
    // API FakeStore selalu return 200 jika format benar
    return response.statusCode == 200;
  }
}