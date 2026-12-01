import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_19_safaraz/Controllers/home_controller.dart';
import 'package:pas_19_safaraz/routes.dart';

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
      body: Obx(
        () => ListView.builder(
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
                  // Memanggil format rupiah lewat controller
                  controller.formatRupiah(makanan.hargaMakanan),
                  style: TextStyle(color: Colors.brown[600], fontWeight: FontWeight.w600),
                ),
                trailing: const Icon(Icons.arrow_forward_ios, color: Colors.brown, size: 18),
                onTap: () {
                  Get.toNamed(Routes.detailMakananPage, arguments: {"makanan": makanan});
                },
              ),
            );
          },
        ),
      ),
    );
  }
}