import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'address_screen.dart';
import 'about_us_screen.dart';
import 'faq_screen.dart';

class ProfileScreen extends StatefulWidget {
  final VoidCallback onOpenOrders;
  const ProfileScreen({super.key, required this.onOpenOrders});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _userName = 'Azzahra';
  String _userPhone = '0811-1221-2919';

  void _editProfileDialog() {
    final nameCtrl = TextEditingController(text: _userName);
    final phoneCtrl = TextEditingController(text: _userPhone);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Profil'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Nama Lengkap'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Nomor HP'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFBC02D),
              foregroundColor: Colors.black,
            ),
            onPressed: () {
              setState(() {
                if (nameCtrl.text.trim().isNotEmpty) {
                  _userName = nameCtrl.text.trim();
                }
                if (phoneCtrl.text.trim().isNotEmpty) {
                  _userPhone = phoneCtrl.text.trim();
                }
              });
              Navigator.pop(context);
            },
            child: const Text('Simpan', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuTile(IconData icon, String title, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: Colors.black, size: 24),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5),
        ),
        trailing: const Icon(Icons.chevron_right_rounded, color: Colors.black),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header Hitam Profil
        Container(
          color: const Color(0xFF141414),
          padding: const EdgeInsets.fromLTRB(22, 56, 22, 28),
          child: Row(
            children: [
              CircleAvatar(
                radius: 38,
                backgroundColor: const Color(0xFFFBC02D),
                child: Text(
                  _userName.isNotEmpty ? _userName[0].toUpperCase() : 'A',
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w900,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _userName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _userPhone,
                      style: const TextStyle(color: Colors.white70, fontSize: 13.5),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: _editProfileDialog,
                icon: const Icon(Icons.edit_note_rounded, color: Colors.white, size: 28),
              ),
            ],
          ),
        ),

        // Daftar Menu Profil
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                _buildMenuTile(Icons.location_on_rounded, 'Alamat Saya', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AddressScreen()),
                  );
                }),
                _buildMenuTile(
                  Icons.assignment_rounded,
                  'Riwayat Pesanan',
                  widget.onOpenOrders,
                ),
                _buildMenuTile(Icons.storefront_rounded, 'Tentang Kami', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AboutUsScreen()),
                  );
                }),
                _buildMenuTile(Icons.help_rounded, 'Bantuan & FAQ', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const FaqScreen()),
                  );
                }),
                const Spacer(),

                // Tombol Keluar Merah (Kembali ke Halaman Login)
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.grey.shade400),
                  ),
                  child: ListTile(
                    onTap: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => const LoginScreen()),
                        (route) => false,
                      );
                    },
                    leading: const Icon(Icons.logout_rounded, color: Colors.red),
                    title: const Text(
                      'Keluar',
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ],
    );
  }
}