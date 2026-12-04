import 'package:flutter/material.dart';
import '../models/app_data.dart';
import 'checkout_screen.dart';
import 'address_screen.dart';

class OrderMethodScreen extends StatefulWidget {
  const OrderMethodScreen({super.key});

  @override
  State<OrderMethodScreen> createState() => _OrderMethodScreenState();
}

class _OrderMethodScreenState extends State<OrderMethodScreen> {
  String _selectedMethod = AppState.instance.orderMethod;
  String _selectedPayment = 'QRIS';
  final TextEditingController _courierNoteController = TextEditingController();

  Widget _buildMethodBox({
    required String title,
    required String subtitle,
    required IconData icon,
    required String value,
  }) {
    final isSelected = _selectedMethod == value;
    return GestureDetector(
      onTap: () => setState(() => _selectedMethod = value),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFFF8E1) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? const Color(0xFFFBC02D) : Colors.grey.shade400,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, size: 38, color: Colors.black),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 12.5, color: Colors.black87),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentBox(String label, IconData icon) {
    final isSelected = _selectedPayment == label;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedPayment = label),
        child: Container(
          height: 58,
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFFFF8E1) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? const Color(0xFFFBC02D) : Colors.grey.shade400,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.black, size: 24),
              const SizedBox(width: 10),
              Text(
                label,
                style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF141414),
        foregroundColor: Colors.white,
        title: const Text('Pilih Metode Pesanan', style: TextStyle(fontSize: 18)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildMethodBox(
              title: 'Delivery',
              subtitle: 'Pesanan diantar ke alamatmu',
              icon: Icons.two_wheeler_rounded,
              value: 'Delivery',
            ),
            const SizedBox(height: 14),
            _buildMethodBox(
              title: 'Pick Up',
              subtitle: 'Ambil sendiri di lokasi',
              icon: Icons.storefront_rounded,
              value: 'Pick Up',
            ),
            const SizedBox(height: 22),

            // Alamat Pengiriman
            const Text(
              'Alamat Pengiriman',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade400),
              ),
              child: Row(
                children: [
                  Icon(Icons.location_on_rounded, color: Colors.grey.shade600, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _selectedMethod == 'Delivery'
                          ? AppState.instance.deliveryAddress
                          : 'Warung Suka Suka - Jl. Kenanga No. 12, Medan',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                    ),
                  ),
                  if (_selectedMethod == 'Delivery')
                    GestureDetector(
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AddressScreen(),
                          ),
                        );
                        setState(() {});
                      },
                      child: const Text(
                        'Ubah',
                        style: TextStyle(
                          color: Color(0xFFD49A00),
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Catatan untuk kurir (Opsional)
            const Text(
              'Catatan untuk kurir (Opsional)',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _courierNoteController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Contoh : titip di depan rumah',
                hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 12.5),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFFFBC02D)),
                ),
              ),
            ),
            const SizedBox(height: 18),

            // Metode Pembayaran (QRIS & COD)
            const Text(
              'Metode Pembayaran',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                _buildPaymentBox('QRIS', Icons.account_balance_wallet_rounded),
                const SizedBox(width: 12),
                _buildPaymentBox('COD', Icons.payments_rounded),
              ],
            ),
            const SizedBox(height: 26),

            // Tombol Lanjut ke Checkout
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  AppState.instance.orderMethod = _selectedMethod;
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CheckoutScreen(
                        paymentMethod: _selectedPayment,
                        courierNote: _courierNoteController.text.trim(),
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFBC02D),
                  foregroundColor: Colors.black,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Lanjut ke Checkout',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}