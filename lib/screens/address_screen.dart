import 'package:flutter/material.dart';
import '../models/app_data.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  final List _addresses = [
    {
      'street': 'Jl. Kenanga No. 12, Medan',
      'detail': 'Kec. Medan Tembung, Kota Medan\nSumatera Utara - 20222',
      'isDefault': true,
    },
  ];

  void _showAddressForm({int? editIndex}) {
    final isEdit = editIndex != null;
    final streetCtrl = TextEditingController(
      text: isEdit ? _addresses[editIndex]['street'].toString() : '',
    );
    final detailCtrl = TextEditingController(
      text: isEdit
          ? _addresses[editIndex]['detail'].toString().replaceAll('\n', ', ')
          : '',
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isEdit ? 'Edit Alamat' : 'Tambah Alamat Baru'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: streetCtrl,
              decoration: const InputDecoration(
                labelText: 'Alamat Jalan / Nomor Rumah',
                hintText: 'Contoh: Jl. Melati No. 5, Medan',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: detailCtrl,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Kecamatan, Kota & Kode Pos',
                hintText: 'Contoh: Kec. Medan Johor, Kota Medan - 20143',
              ),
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
              if (streetCtrl.text.trim().isEmpty) return;
              setState(() {
                if (isEdit) {
                  _addresses[editIndex]['street'] = streetCtrl.text.trim();
                  _addresses[editIndex]['detail'] = detailCtrl.text.trim();
                  if (_addresses[editIndex]['isDefault'] == true) {
                    AppState.instance.deliveryAddress = streetCtrl.text.trim();
                  }
                } else {
                  _addresses.add({
                    'street': streetCtrl.text.trim(),
                    'detail': detailCtrl.text.trim().isEmpty
                        ? 'Kota Medan, Sumatera Utara'
                        : detailCtrl.text.trim(),
                    'isDefault': _addresses.isEmpty,
                  });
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

  void _setAsDefault(int index) {
    setState(() {
      for (int i = 0; i < _addresses.length; i++) {
        _addresses[i]['isDefault'] = (i == index);
      }
      AppState.instance.deliveryAddress = _addresses[index]['street'].toString();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Alamat utama berhasil diperbarui!'),
        duration: Duration(seconds: 1),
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
        title: const Text('Alamat Saya', style: TextStyle(fontSize: 18)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ...List.generate(_addresses.length, (index) {
              final item = _addresses[index];
              final isDefault = item['isDefault'] == true;

              return GestureDetector(
                onTap: () => _setAsDefault(index),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isDefault ? Colors.grey.shade500 : Colors.grey.shade300,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.location_on_rounded, color: Colors.grey.shade600, size: 22),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              item['street'].toString(),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14.5,
                              ),
                            ),
                          ),
                          if (isDefault)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFF8E1),
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(color: const Color(0xFFFBC02D)),
                              ),
                              child: const Text(
                                'Default',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Padding(
                        padding: const EdgeInsets.only(left: 30),
                        child: Text(
                          item['detail'].toString(),
                          style: TextStyle(
                            fontSize: 12.5,
                            color: Colors.grey.shade500,
                            height: 1.4,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          InkWell(
                            onTap: () => _showAddressForm(editIndex: index),
                            child: const Padding(
                              padding: EdgeInsets.all(4),
                              child: Icon(Icons.edit_square, size: 20, color: Colors.black87),
                            ),
                          ),
                          const SizedBox(width: 8),
                          InkWell(
                            onTap: () {
                              if (_addresses.length > 1) {
                                setState(() => _addresses.removeAt(index));
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Minimal harus ada 1 alamat tersimpan.'),
                                    duration: Duration(seconds: 1),
                                  ),
                                );
                              }
                            },
                            child: const Padding(
                              padding: EdgeInsets.all(4),
                              child: Icon(Icons.delete_rounded, size: 20, color: Colors.black87),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),

            const SizedBox(height: 8),

            // Tombol Kuning Tambah Alamat
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () => _showAddressForm(),
                icon: const Icon(Icons.add_box_rounded, color: Colors.black, size: 22),
                label: const Text(
                  'Tambah Alamat',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFBC02D),
                  foregroundColor: Colors.black,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}