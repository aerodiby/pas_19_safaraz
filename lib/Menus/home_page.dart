import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_19_safaraz/Controllers/home_controller.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3E9),
      appBar: AppBar(
        title: const Text("Katalog Kuliner"),
        backgroundColor: const Color(0xFF4E342E),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Bagian Atas: List Makanan
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: controller.listMakanan.length,
              itemBuilder: (context, index) {
                final makanan = controller.listMakanan[index];
                return Card(
                  color: Colors.white,
                  elevation: 3,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        makanan.imageUrl,
                        height: 60,
                        width: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      makanan.namaMakanan,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF4E342E)),
                    ),
                    subtitle: Text(
                      controller.formatRupiah(makanan.hargaMakanan),
                      style: TextStyle(color: Colors.brown[600], fontWeight: FontWeight.w600),
                    ),
                    
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove_circle_outline, color: Colors.brown),
                          onPressed: () => controller.kurangiDariKeranjang(makanan),
                        ),
                        Obx(() => Text(
                          '${controller.keranjang[makanan] ?? 0}',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF4E342E)),
                        )),
                        IconButton(
                          icon: const Icon(Icons.add_circle, color: Color(0xFF5D4037)),
                          onPressed: () => controller.tambahKeKeranjang(makanan),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Bagian Bawah: Panel Perhitungan & Rincian Pesanan
          Obx(() {
            if (controller.keranjang.isEmpty) return const SizedBox();

            return Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -5))
                ],
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text("Rincian Pesanan:", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4E342E))),
                  const SizedBox(height: 8),
                  
                  ...controller.keranjang.entries.map((entry) {
                    final makanan = entry.key;
                    final jumlah = entry.value;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              "${jumlah}x ${makanan.namaMakanan}", 
                              style: TextStyle(color: Colors.brown[700], fontSize: 13),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Text(
                            controller.formatRupiah(makanan.hargaMakanan * jumlah),
                            style: TextStyle(color: Colors.brown[900], fontSize: 13),
                          ),
                        ],
                      ),
                    );
                  }),
                  
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Divider(color: Colors.brown, thickness: 0.5),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Subtotal:", style: TextStyle(color: Colors.grey)),
                      Text(controller.formatRupiah(controller.subTotal), style: const TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("PPN (5%):", style: TextStyle(color: Colors.grey)),
                      Text("+ ${controller.formatRupiah(controller.ppn)}", style: const TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Diskon (${controller.teksPersenDiskon}):", style: const TextStyle(color: Colors.grey)),
                      Text("- ${controller.formatRupiah(controller.nominalDiskon)}", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Divider(color: Colors.brown),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("TOTAL BAYAR", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF4E342E))),
                      Text(
                        controller.formatRupiah(controller.totalBayar), 
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Color(0xFF4E342E))
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 16), // Jarak sebelum tombol checkout

                  // --- TAMBAHAN BARU: Tombol Checkout ---
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF5D4037),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () {
                      // Menampilkan pesan sukses
                      Get.snackbar(
                        "Pembayaran Berhasil!", 
                        "Pesanan Anda sedang diproses.",
                        backgroundColor: Colors.green[700],
                        colorText: Colors.white,
                        snackPosition: SnackPosition.TOP,
                        margin: const EdgeInsets.all(12),
                        icon: const Icon(Icons.check_circle, color: Colors.white),
                      );
                      // Mengosongkan keranjang
                      controller.keranjang.clear();
                    },
                    child: const Text(
                      "CHECKOUT SEKARANG", 
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)
                    ),
                  ),
                  // --- Akhir Tombol Checkout ---

                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}