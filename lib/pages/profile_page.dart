// lib/pages/profile_page.dart
import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class ProfilePage extends StatefulWidget {
  final VoidCallback onLogout;

  const ProfilePage({super.key, required this.onLogout});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String nim = 'Loading...';
  String nama = 'Putri Adelia Suwono';

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final savedNim = await StorageService.getNim();
    if (mounted) {
      setState(() {
        nim = savedNim ?? 'Tidak diketahui';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Foto Profil
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(colors: [Color(0xFFD4617A), Color(0xFFB84C66)]),
                boxShadow: [
                  BoxShadow(color: const Color(0xFFD4617A).withOpacity(0.3), blurRadius: 15, spreadRadius: 3),
                ],
              ),
              child: const Center(
                child: Icon(Icons.person, size: 50, color: Colors.white),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              nama,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF3A2A33)),
            ),
            const Text(
              'Mahasiswi PBM 2026',
              style: TextStyle(fontSize: 12, color: Color(0xFF8E7A83)),
            ),
            const SizedBox(height: 30),
            // Card Info
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5)),
                ],
              ),
              child: Column(
                children: [
                  _buildInfoRow(Icons.numbers_outlined, 'NIM', nim), // ✅ NIM dari login
                  const Divider(height: 1, thickness: 0.5, indent: 16, endIndent: 16),
                  _buildInfoRow(Icons.email_outlined, 'Email', 'putri@example.com'),
                  const Divider(height: 1, thickness: 0.5, indent: 16, endIndent: 16),
                  _buildInfoRow(Icons.phone_outlined, 'No. HP', '08123456789'),
                ],
              ),
            ),
            const SizedBox(height: 30),
            // Tombol Logout
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: widget.onLogout,
                icon: const Icon(Icons.logout_outlined, size: 18),
                label: const Text('Logout', style: TextStyle(fontSize: 14)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFFD4617A),
                  side: const BorderSide(color: Color(0xFFD4617A)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Icon(icon, size: 20, color: const Color(0xFFD4617A)),
          const SizedBox(width: 12),
          Text(label, style: const TextStyle(fontSize: 13, color: Color(0xFF8E7A83))),
          const Spacer(),
          Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Color(0xFF3A2A33))),
        ],
      ),
    );
  }
}