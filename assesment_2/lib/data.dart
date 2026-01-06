// data.dart
import 'models.dart';

Product? globalProductData; 
List<CartItem> myCart = [];

List<Map<String, dynamic>> myHistory = []; 

List<Product> myWishlist = [];

String formatRupiah(double price) {
  return "Rp. ${price.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}";
}