import 'package:flutter/material.dart';

class Product {
  final String id;
  final String name;
  final String category;
  final int price;
  final String description;
  final String imageAsset;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.description,
    required this.imageAsset,
  });
}

class CartItem {
  final Product product;
  int quantity;
  String note;

  CartItem({
    required this.product,
    this.quantity = 1,
    this.note = '',
  });
}

class OrderRecord {
  final String orderCode;
  final String date;
  final String method; // 'Delivery' atau 'Pick Up'
  final String paymentMethod; // 'QRIS' atau 'COD'
  final String address;
  final List<CartItem> items;
  final int subtotal;
  final int deliveryFee;
  final int total;
  String status;

  OrderRecord({
    required this.orderCode,
    required this.date,
    required this.method,
    required this.paymentMethod,
    required this.address,
    required this.items,
    required this.subtotal,
    required this.deliveryFee,
    required this.total,
    this.status = 'Sedang Berlangsung',
  });
}

/// Widget gambar produk lokal dengan fallback aman jika file belum ada di assets
class ProductImage extends StatelessWidget {
  final String assetPath;
  final String category;
  final double? width;
  final double? height;
  final BoxFit fit;

  const ProductImage({
    super.key,
    required this.assetPath,
    required this.category,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  IconData _fallbackIcon() {
    switch (category) {
      case 'Kebab':
        return Icons.wrap_text_rounded;
      case 'Burger':
        return Icons.lunch_dining_rounded;
      case 'Dimsum':
        return Icons.tapas_rounded;
      case 'Minuman':
        return Icons.local_drink_rounded;
      default:
        return Icons.fastfood_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      assetPath,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (_, __, ___) => Container(
        width: width,
        height: height,
        color: const Color(0xFFFCE89B),
        alignment: Alignment.center,
        child: Icon(
          _fallbackIcon(),
          size: (height != null && height! < 70) ? 26 : 42,
          color: Colors.black54,
        ),
      ),
    );
  }
}

class AppState {
  AppState._();
  static final AppState instance = AppState._();

  String deliveryAddress = 'Jl. Kenanga No. 12, Medan';
  String orderMethod = 'Delivery'; // 'Delivery' atau 'Pick Up'

  final List<Product> allProducts = const [
    // KATEGORI: KEBAB
    Product(
      id: 'k1',
      name: 'Kebab Suka Suka',
      category: 'Kebab',
      price: 15000,
      description:
          'Kebab dengan isian sayuran segar, saus spesial, dan daging pilihan. Cocok untuk menemani aktivitas harianmu!',
      imageAsset: 'assets/images/kebab_katalog.png',
    ),
    Product(
      id: 'k2',
      name: 'Kebab Suka',
      category: 'Kebab',
      price: 10000,
      description:
          'Porsi pas dengan tortilla lembut panggang, irisan daging sapi gurih, selada segar, dan saus mayones spesial.',
      imageAsset: 'assets/images/kebab_katalog.png',
    ),
    Product(
      id: 'k3',
      name: 'Kebab Triple Suka',
      category: 'Kebab',
      price: 20000,
      description:
          'Porsi ekstra jumbo dengan triple daging kebab sapi, keju slice lumer, sayuran renyah, dan racikan saus nikmat.',
      imageAsset: 'assets/images/kebab_katalog.png',
    ),

    // KATEGORI: BURGER
    Product(
      id: 'b1',
      name: 'Burger Suka Suka',
      category: 'Burger',
      price: 15000,
      description:
          'Roti burger wijen panggang dengan patty daging sapi juicy, keju cheddar lumer, selada segar, tomat, dan saus spesial.',
      imageAsset: 'assets/images/burger_katalog.png',
    ),
    Product(
      id: 'b2',
      name: 'Burger Double Cheese',
      category: 'Burger',
      price: 20000,
      description:
          'Double patty daging sapi panggang berlapis dua lembar keju cheddar leleh, sayuran segar, dan saus gurih nikmat.',
      imageAsset: 'assets/images/burger_katalog.png',
    ),

    // KATEGORI: DIMSUM
    Product(
      id: 'd1',
      name: 'Dimsum Ayam Original',
      category: 'Dimsum',
      price: 12000,
      description:
          'Dimsum kukus isi daging ayam cincang lembut dengan topping wortel dan saus sambal asam manis khas rumahan (isi 4 pcs).',
      imageAsset: 'assets/images/dimsum_katalog.png',
    ),
    Product(
      id: 'd2',
      name: 'Dimsum Mentai Spesial',
      category: 'Dimsum',
      price: 16000,
      description:
          'Dimsum ayam lembut disiram saus mentai creamy gurih yang dipanggang torch (isi 4 pcs).',
      imageAsset: 'assets/images/dimsum_katalog.png',
    ),

    // KATEGORI: MINUMAN
    Product(
      id: 'm1',
      name: 'Es Teh Manis Segar',
      category: 'Minuman',
      price: 5000,
      description:
          'Teh seduh pilihan disajikan dingin dengan manis pas yang menyegarkan.',
      imageAsset: 'assets/images/minuman_katalog.png',
    ),
    Product(
      id: 'm2',
      name: 'Es Jeruk Peras',
      category: 'Minuman',
      price: 7000,
      description:
          'Perasan jeruk segar alami dengan es batu dingin pelepas dahaga.',
      imageAsset: 'assets/images/minuman_katalog.png',
    ),

    // KATEGORI: TOPING
    Product(
      id: 't1',
      name: 'Ekstra Keju Cheddar',
      category: 'Toping',
      price: 4000,
      description: 'Tambahan keju cheddar slice gurih untuk kebab atau burger.',
      imageAsset: 'assets/images/toping_katalog.jpg',
    ),
    Product(
      id: 't2',
      name: 'Ekstra Saus Keju / Mentai',
      category: 'Toping',
      price: 5000,
      description: 'Tambahan saus cocol keju atau mentai creamy dalam cup terpisah.',
      imageAsset: 'assets/images/toping_katalog.jpg',
    ),
  ];

  final List<CartItem> cart = [];
  final List<OrderRecord> orders = [];

  int get cartTotalItems =>
      cart.fold(0, (sum, item) => sum + item.quantity);

  int get cartSubtotal =>
      cart.fold(0, (sum, item) => sum + (item.product.price * item.quantity));

  void addToCart(Product product, {int qty = 1, String note = ''}) {
    final existingIndex = cart.indexWhere(
      (item) => item.product.id == product.id && item.note == note,
    );
    if (existingIndex != -1) {
      cart[existingIndex].quantity += qty;
    } else {
      cart.add(CartItem(product: product, quantity: qty, note: note));
    }
  }

  /// Overlay popup di tengah layar memakai icon_success2.png
  static void showCartSuccessOverlay(BuildContext context, {VoidCallback? onClosed}) {
    showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withOpacity(0.25),
      builder: (dialogContext) {
        Future.delayed(const Duration(milliseconds: 1300), () {
          if (dialogContext.mounted && Navigator.canPop(dialogContext)) {
            Navigator.pop(dialogContext);
          }
        });

        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          insetPadding: const EdgeInsets.symmetric(horizontal: 42),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 22),
            decoration: BoxDecoration(
              color: const Color(0xFFFCE89B),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFFBC02D), width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.12),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'assets/images/icon_success2.png',
                  width: 96,
                  height: 80,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => const Icon(
                    Icons.check_circle_rounded,
                    size: 64,
                    color: Color(0xFFFBC02D),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Berhasil menambahkan ke keranjang.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ).then((_) {
      if (onClosed != null) onClosed();
    });
  }

  static String formatRupiah(int amount) {
    final str = amount.toString();
    final buffer = StringBuffer();
    int count = 0;
    for (int i = str.length - 1; i >= 0; i--) {
      buffer.write(str[i]);
      count++;
      if (count == 3 && i != 0) {
        buffer.write('.');
        count = 0;
      }
    }
    return 'Rp. ${buffer.toString().split('').reversed.join()}';
  }
}