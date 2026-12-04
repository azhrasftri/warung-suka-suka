import 'package:flutter/material.dart';
import '../models/app_data.dart';
import 'order_success_screen.dart';

class CheckoutScreen extends StatelessWidget {
  final String paymentMethod;
  final String courierNote;

  const CheckoutScreen({
    super.key,
    this.paymentMethod = 'QRIS',
    this.courierNote = '',
  });

  void _confirmOrder(BuildContext context) {
    final cartItems = AppState.instance.cart;
    if (cartItems.isEmpty) return;

    final subtotal = AppState.instance.cartSubtotal;
    final ongkir = AppState.instance.orderMethod == 'Delivery' ? 5000 : 0;
    final total = subtotal + ongkir;

    final orderNumber = '#WSS00${AppState.instance.orders.length + 1}';
    final copiedItems = cartItems
        .map((c) => CartItem(product: c.product, quantity: c.quantity, note: c.note))
        .toList();

    final newOrder = OrderRecord(
      orderCode: orderNumber,
      date: '04 Des 2026, 21:25',
      method: AppState.instance.orderMethod,
      paymentMethod: paymentMethod,
      address: AppState.instance.orderMethod == 'Delivery'
          ? AppState.instance.deliveryAddress
          : 'Warung Suka Suka - Jl. Kenanga No. 12, Medan',
      items: copiedItems,
      subtotal: subtotal,
      deliveryFee: ongkir,
      total: total,
      status: 'Sedang Berlangsung',
    );

    AppState.instance.orders.insert(0, newOrder);
    AppState.instance.cart.clear();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => OrderSuccessScreen(order: newOrder),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cartItems = AppState.instance.cart;
    final subtotal = AppState.instance.cartSubtotal;
    final ongkir = AppState.instance.orderMethod == 'Delivery' ? 5000 : 0;
    final total = subtotal + ongkir;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF141414),
        foregroundColor: Colors.white,
        title: const Text('Checkout', style: TextStyle(fontSize: 18)),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Ringkasan Pesanan',
                    style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
                  ),
                  const SizedBox(height: 14),
                  ...cartItems.map((item) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: ProductImage(
                              assetPath: item.product.imageAsset,
                              category: item.product.category,
                              width: 52,
                              height: 52,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              item.product.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13.5,
                              ),
                            ),
                          ),
                          Text(
                            '${item.quantity}x',
                            style: const TextStyle(fontSize: 13.5),
                          ),
                          const SizedBox(width: 18),
                          Text(
                            AppState.formatRupiah(item.product.price * item.quantity),
                            style: const TextStyle(fontSize: 13.5),
                          ),
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 14),

                  // Metode Pesanan
                  const Text(
                    'Metode Pesanan',
                    style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade400),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.location_on_rounded, size: 28, color: Colors.black),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppState.instance.orderMethod,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                AppState.instance.orderMethod == 'Delivery'
                                    ? AppState.instance.deliveryAddress
                                    : 'Warung Suka Suka - Jl. Kenanga No. 12, Medan',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Metode Pembayaran
                  const Text(
                    'Metode Pembayaran',
                    style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade400),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          paymentMethod == 'QRIS'
                              ? Icons.account_balance_wallet_rounded
                              : Icons.payments_rounded,
                          size: 28,
                          color: Colors.black,
                        ),
                        const SizedBox(width: 14),
                        Text(
                          paymentMethod,
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 17,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Rincian Bawah & Tombol Lanjutkan
          Container(
            padding: const EdgeInsets.fromLTRB(22, 16, 22, 26),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey.shade300)),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Subtotal', style: TextStyle(color: Colors.grey.shade600)),
                    Text(
                      AppState.formatRupiah(subtotal),
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Ongkir', style: TextStyle(color: Colors.grey.shade600)),
                    Text(
                      AppState.formatRupiah(ongkir),
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ],
                ),
                const Divider(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Total',
                      style: TextStyle(fontWeight: FontWeight.w900, fontSize: 17),
                    ),
                    Text(
                      AppState.formatRupiah(total),
                      style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 17),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () => _confirmOrder(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFBC02D),
                      foregroundColor: Colors.black,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Lanjutkan',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}