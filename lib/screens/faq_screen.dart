import 'package:flutter/material.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  final List _faqList = const [
    {
      'q': 'Bagaimana Cara Memesan?',
      'a': 'Pilih menu favoritmu di halaman Beranda atau Menu, tentukan jumlah dan catatan (opsional), lalu klik Tambah ke Keranjang dan lanjutkan ke Checkout.',
    },
    {
      'q': 'Metode Pembayaran Apa Saja yang Tersedia?',
      'a': 'Saat ini Warung Suka Suka mendukung pembayaran non-tunai melalui QRIS serta pembayaran tunai di tempat (COD).',
    },
    {
      'q': 'Berapa Biaya Ongkos Kirim (Delivery)?',
      'a': 'Biaya pengantaran flat sebesar Rp. 5.000 untuk area sekitar Medan. Jika memilih metode Pick Up (ambil sendiri), bebas biaya ongkir (Rp. 0).',
    },
    {
      'q': 'Bagaimana Cara Mengambil Pesanan (Pick Up)?',
      'a': 'Pilih metode Pick Up saat pemesanan, lalu datang langsung ke kedai Warung Suka Suka dengan menunjukkan nomor pesanan (contoh: #WSS001).',
    },
    {
      'q': 'Apakah Bisa Menambah Catatan Khusus pada Menu?',
      'a': 'Bisa! Pada halaman Detail Produk sebelum memasukkan ke keranjang, isi kolom Catatan (misalnya: tidak pedas, saus dipisah, atau tambah sayur).',
    },
    {
      'q': 'Berapa Lama Pesanan Diproses?',
      'a': 'Pesanan akan langsung diproses setelah dikonfirmasi dan biasanya siap dalam waktu 10–20 menit tergantung antrean kedai.',
    },
    {
      'q': 'Bagaimana Jika Pesanan Belum Sampai atau Salah?',
      'a': 'Silakan hubungi admin Warung Suka Suka melalui tombol Chat Sekarang di bawah ini dengan menyertakan nomor pesananmu.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF141414),
        foregroundColor: Colors.white,
        title: const Text('Bantuan & FAQ', style: TextStyle(fontSize: 18)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Pertanyaan yang sering ditanyakan',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 16),

            // Daftar Accordion Pertanyaan & Jawaban
            ..._faqList.map((item) {
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade400),
                ),
                child: Theme(
                  data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                  child: ExpansionTile(
                    tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                    childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                    trailing: const Icon(Icons.chevron_right_rounded, color: Colors.black),
                    title: Text(
                      item['q'].toString(),
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    children: [
                      Text(
                        item['a'].toString(),
                        style: TextStyle(
                          fontSize: 12.5,
                          color: Colors.grey.shade700,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),

            const SizedBox(height: 10),

            // Kartu Kuning WhatsApp di Bawah
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFFCE89B),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFFBC02D)),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.chat_rounded,
                          color: Color(0xFFFBC02D),
                          size: 26,
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Butuh bantuan lebih lanjut?',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Hubungi kami di WhatsApp',
                              style: TextStyle(fontSize: 12.5, color: Colors.black87),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 46,
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Menghubungkan ke WhatsApp Warung Suka Suka (0811-1221-2919)...'),
                            backgroundColor: Colors.black87,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1C1C1C),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Chat Sekarang',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}