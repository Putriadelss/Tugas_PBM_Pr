// lib/pages/home_page.dart
import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/product_service.dart';
import '../services/storage_service.dart';
import '../widgets/product_card.dart';
import 'add_product_page.dart';
import 'login_page.dart';
import 'profile_page.dart';
import 'submit_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  List<ProductModel> products = [];
  List<ProductModel> filteredProducts = [];
  bool isLoading = true;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadProducts();
    _searchController.addListener(_filterProducts);
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterProducts);
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadProducts() async {
    setState(() => isLoading = true);
    try {
      products = await ProductService.getProducts();
      filteredProducts = List.from(products);
    } catch (e) {
      debugPrint('Error: $e');
    }
    if (mounted) {
      setState(() => isLoading = false);
    }
  }

  void _filterProducts() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        filteredProducts = List.from(products);
      } else {
        filteredProducts = products.where((product) {
          return product.name.toLowerCase().contains(query) ||
              product.description.toLowerCase().contains(query);
        }).toList();
      }
    });
  }

  Future<void> _logout() async {
    await StorageService.removeToken();
    if (!mounted) return;
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage()));
  }

  void _goToSubmit() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const SubmitPage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topRight,
            radius: 1.5,
            colors: [
              Color(0xFFFDF5F7),
              Color(0xFFF9E6EC),
              Color(0xFFF0D9E1),
            ],
          ),
        ),
        child: Column(
          children: [
            // Header
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const LinearGradient(
                              colors: [Color(0xFFD4617A), Color(0xFFB84C66)],
                            ),
                          ),
                          child: const Icon(Icons.shopping_bag_outlined, color: Colors.white, size: 20),
                        ),
                        const SizedBox(width: 10),
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Selamat Datang,', style: TextStyle(fontSize: 10, color: Color(0xFF8E7A83))),
                            Text('Putri Adelia Suwono', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF3A2A33))),
                          ],
                        ),
                      ],
                    ),
                    // ✅ HANYA TOMBOL SUBMIT (Logout di Profil)
                    IconButton(
                      onPressed: _goToSubmit,
                      icon: const Icon(Icons.send_outlined, size: 20, color: Color(0xFFD4617A)),
                    ),
                  ],
                ),
              ),
            ),
            // Body
            Expanded(
              child: IndexedStack(
                index: _currentIndex,
                children: [
                  // Halaman Produk
                  RefreshIndicator(
                    onRefresh: _loadProducts,
                    color: const Color(0xFFD4617A),
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Card Total Produk
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFD4617A), Color(0xFFB84C66)],
                              ),
                              borderRadius: BorderRadius.circular(24),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFFD4617A).withOpacity(0.3),
                                  blurRadius: 20,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.inventory_2_outlined, color: Colors.white, size: 30),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  filteredProducts.length.toString(),
                                  style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                                ),
                                const Text('Total Produk', style: TextStyle(fontSize: 13, color: Colors.white70)),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          // Search Bar
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: TextField(
                              controller: _searchController,
                              decoration: InputDecoration(
                                hintText: 'Cari produk...',
                                hintStyle: const TextStyle(fontSize: 13, color: Color(0xFF8E7A83)),
                                prefixIcon: const Icon(Icons.search, size: 20, color: Color(0xFFD4617A)),
                                suffixIcon: _searchController.text.isNotEmpty
                                    ? IconButton(
                                        onPressed: () {
                                          _searchController.clear();
                                        },
                                        icon: const Icon(Icons.close, size: 18, color: Color(0xFF8E7A83)),
                                      )
                                    : null,
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          // Header + Total Item
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('✨ Koleksi Saya', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF3A2A33))),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFD4617A).withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  '${filteredProducts.length} Item',
                                  style: const TextStyle(fontSize: 12, color: Color(0xFFD4617A), fontWeight: FontWeight.w500),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          // List produk
                          if (isLoading)
                            const Center(child: CircularProgressIndicator(color: Color(0xFFD4617A)))
                          else if (filteredProducts.isEmpty)
                            Container(
                              padding: const EdgeInsets.all(40),
                              alignment: Alignment.center,
                              child: Column(
                                children: [
                                  const Icon(Icons.search_off, size: 50, color: Color(0xFFD4617A)),
                                  const SizedBox(height: 12),
                                  const Text('Produk tidak ditemukan', style: TextStyle(fontSize: 13, color: Color(0xFF8E7A83))),
                                  const SizedBox(height: 16),
                                  ElevatedButton.icon(
                                    onPressed: () {
                                      _searchController.clear();
                                    },
                                    icon: const Icon(Icons.refresh, size: 16),
                                    label: const Text('Refresh', style: TextStyle(fontSize: 12)),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFFD4617A),
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          else
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: filteredProducts.length,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: ProductCard(
                                    product: filteredProducts[index],
                                    onDelete: _loadProducts,
                                  ),
                                );
                              },
                            ),
                        ],
                      ),
                    ),
                  ),
                  // Halaman Profil
                  ProfilePage(onLogout: _logout),
                ],
              ),
            ),
            // Bottom Navigation Bar
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5)),
                ],
              ),
              child: BottomNavigationBar(
                currentIndex: _currentIndex,
                onTap: (index) => setState(() => _currentIndex = index),
                backgroundColor: Colors.transparent,
                selectedItemColor: const Color(0xFFD4617A),
                unselectedItemColor: Colors.grey,
                elevation: 0,
                type: BottomNavigationBarType.fixed,
                items: const [
                  BottomNavigationBarItem(icon: Icon(Icons.shopping_bag_outlined), label: 'Produk'),
                  BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profil'),
                ],
              ),
            ),
          ],
        ),
      ),
      // Floating Action Button
      floatingActionButton: _currentIndex == 0
          ? Padding(
              padding: const EdgeInsets.only(bottom: 80),
              child: FloatingActionButton(
                onPressed: () async {
                  final result = await Navigator.push(context, MaterialPageRoute(builder: (_) => const AddProductPage()));
                  if (result == true) await _loadProducts();
                },
                backgroundColor: const Color(0xFFD4617A),
                foregroundColor: Colors.white,
                elevation: 8,
                child: const Icon(Icons.add, size: 24),
              ),
            )
          : null,
    );
  }
}