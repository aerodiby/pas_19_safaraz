import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:pas_19_safaraz/Models/makanan_model.dart';

class DetailMakananController extends GetxController {
  late MakananModel makanan;
  
  final TextEditingController jumlahController = TextEditingController();

  var subTotal = 0.0.obs;
  var ppn = 0.0.obs;
  var total = 0.0.obs;
  var isCalculated = false.obs;

  // Fungsi format Rupiah di dalam Controller
  String formatRupiah(double angka) {
    String hasil = angka.toInt().toString();
    hasil = hasil.replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.');
    return "Rp $hasil,00";
  }

  @override
  void onInit() {
    super.onInit();
    final argument = Get.arguments;
    makanan = argument["makanan"];
  }

  void bayar() {
    double jumlah = double.tryParse(jumlahController.text) ?? 0;
    
    if (jumlah > 0) {
      subTotal.value = makanan.hargaMakanan * jumlah;
      ppn.value = subTotal.value * 0.05; 
      total.value = subTotal.value + ppn.value;
      isCalculated.value = true;
    } else {
      Get.snackbar("Peringatan", "Masukkan jumlah pesanan yang valid");
    }
  }

  @override
  void onClose() {
    jumlahController.dispose();
    super.onClose();
  }
}