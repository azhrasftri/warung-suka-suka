import 'package:flutter/material.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  Widget _buildSocialItem(
    BuildContext context,
    IconData icon,
    String label,
    String info,
  ) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$label: $info'),
            duration: const Duration(seconds: 2),
            backgroundColor: Colors.black87,
          ),
        );
      },
      child: Column(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Foto Kedai di Bagian Atas + Tombol Back Bulat Hitam
          Stack(
            children: [
              Image.network(
                'https://images.unsplash.com/photo-1555396273-367ea4eb4db5?auto=format&fit=crop&w=900&q=80',
                height: 310,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: CircleAvatar(
                    backgroundColor: Colors.black,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Panel Putih Melengkung
          Expanded(
            child: Transform.translate(
              offset: const Offset(0, -24),
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Tentang Kami',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Warung Suka Suka adalah usaha kuliner rumahan yang menyajikan kebab, burger, dimsum, dan minuman dengan cita rasa yang lezat dan harga yang terjangkau',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Kini, kami hadir lebih dekat dengan kamu melalui pemesanan online. Terimakasih telah menjadi bagian dari perjalanan Warung Suka Suka!',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 32),
                      const Text(
                        'Hubungi Kami',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(height: 18),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildSocialItem(
                            context,
                            Icons.camera_alt_rounded,
                            'Instagram',
                            '@warungsukasuka.id',
                          ),
                          _buildSocialItem(
                            context,
                            Icons.music_note_rounded,
                            'Tiktok',
                            '@warungsukasuka',
                          ),
                          _buildSocialItem(
                            context,
                            Icons.chat_rounded,
                            'WhatsApp',
                            '0811-1221-2919',
                          ),
                          _buildSocialItem(
                            context,
                            Icons.storefront_rounded,
                            'Alamat',
                            'Jl. Kenanga No. 12, Medan',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}