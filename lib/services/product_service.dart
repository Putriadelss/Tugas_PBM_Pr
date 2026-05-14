// lib/services/product_service.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';
import 'api_service.dart';
import 'storage_service.dart';

class ProductService {
  // GET semua produk (hanya milik sendiri sesuai token)
  static Future<List<ProductModel>> getProducts() async {
    try {
      String? token = await StorageService.getToken();

      final url = Uri.parse('${ApiService.baseUrl}/api/products');

      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        List products = data['data']['products'] ?? [];
        return products.map((e) => ProductModel.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      debugPrint('ERROR GET PRODUCTS: $e');
      return [];
    }
  }

  // POST tambah produk (draft)
  static Future<bool> addProduct(ProductModel product) async {
    try {
      String? token = await StorageService.getToken();

      final url = Uri.parse('${ApiService.baseUrl}/api/products');

      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(product.toJson()),
      );

      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      debugPrint('ERROR ADD PRODUCT: $e');
      return false;
    }
  }

  // DELETE produk (soft delete - hanya hilang dari tampilan mahasiswa)
  static Future<bool> deleteProduct(int productId) async {
    try {
      String? token = await StorageService.getToken();

      final url = Uri.parse('${ApiService.baseUrl}/api/products/$productId');

      final response = await http.delete(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      return response.statusCode == 200;
    } catch (e) {
      debugPrint('ERROR DELETE PRODUCT: $e');
      return false;
    }
  }

  // Submit tugas akhir (sesuai ketentuan)
  static Future<bool> submitTask({
    required String name,
    required int price,
    required String description,
    required String githubUrl,
  }) async {
    try {
      String? token = await StorageService.getToken();

      final url = Uri.parse('${ApiService.baseUrl}/api/products/submit');

      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'name': name,
          'price': price,
          'description': description,
          'github_url': githubUrl,
        }),
      );

      return response.statusCode == 200;
    } catch (e) {
      debugPrint('ERROR SUBMIT TASK: $e');
      return false;
    }
  }
}